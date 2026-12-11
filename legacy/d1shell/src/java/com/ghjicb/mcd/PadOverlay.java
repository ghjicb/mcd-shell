package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/**
 * The on-screen gamepad, drawn with the iOS build's own skin (Payload/DmIOS.app/Skin/*.png):
 * one picture per control, the same layout the player already knows.
 *
 * <p>The host takes the gamepad as button bits and stick axes through {@code Native.padInput}
 * (dm_pad_input: "the app routes the touches and tells the host what the game should see"), and
 * takes touches outside the controls as the game's own touch screen. Both go out in one call.
 *
 * <p>The built-in table is only the default: a saved {@link PadLayout} (the player's own positions,
 * edited from the panel's 「操控」section) overrides it per control. Editing is a separate mode —
 * {@link #setEditMode(boolean)} — in which a touch on a control drags it instead of pressing it and
 * nothing is sent to the host. Only positions are editable; sizes are the table's own.
 */
final class PadOverlay extends View {

    private static final String TAG = "McdPad";

    // nn::hid::NpadButton bit order (dm_input.h)
    static final long BTN_A = 1L << 0, BTN_B = 1L << 1, BTN_X = 1L << 2, BTN_Y = 1L << 3;
    private static final long BTN_LS = 1L << 4, BTN_RS = 1L << 5, BTN_L = 1L << 6, BTN_R = 1L << 7;
    private static final long BTN_ZL = 1L << 8, BTN_ZR = 1L << 9, BTN_PLUS = 1L << 10, BTN_MINUS = 1L << 11;
    private static final long BTN_LEFT = 1L << 12, BTN_UP = 1L << 13, BTN_RIGHT = 1L << 14, BTN_DOWN = 1L << 15;

    private static final int STICK_MAX = 32767;
    static final int KIND_BUTTON = 0, KIND_STICK = 1, KIND_DPAD = 2;

    /**
     * The controls, placed where the iOS build puts them (its 2560x1157 screen, as fractions):
     * the chests at the top left and bottom left, the dpad's centre under the first chest, the
     * sword top right, then B, Y, A (the sword with a heart), X, the potion and the blue arrow.
     * The gear and the plus keep this build's own place at the top. btn_up / btn_down are the
     * dpad's up and down (the chest pictures); btn_R is the pad's R. The last column is the default
     * size (1.25 = a quarter bigger than the built-in box, A 2.5 = the sword with a heart twice the
     * box, the left stick 0.75 = smaller).
     */
    private static final Object[][] CTLS = {
            {"settings", BTN_PLUS, 0.10f, 0.10f, KIND_BUTTON, "btn_settings.png", 1.25f},
            {"plus", BTN_PLUS, 0.50f, 0.10f, KIND_BUTTON, "btn_plus.png", 1.25f},
            {"up", BTN_UP, 0.172f, 0.156f, KIND_BUTTON, "btn_up.png", 1.25f},
            {"down", BTN_DOWN, 0.172f, 0.717f, KIND_BUTTON, "btn_down.png", 1.25f},
            {"stick_l", 0L, 0.176f, 0.406f, KIND_STICK, "stick_ring.png", 0.75f},
            {"zr", BTN_ZR, 0.723f, 0.225f, KIND_BUTTON, "btn_ZR.png", 1.25f},
            {"b", BTN_B, 0.602f, 0.181f, KIND_BUTTON, "btn_B.png", 1.25f},
            {"y", BTN_Y, 0.547f, 0.320f, KIND_BUTTON, "btn_Y.png", 1.25f},
            {"a", BTN_A, 0.645f, 0.449f, KIND_BUTTON, "btn_A.png", 2.50f},
            {"x", BTN_X, 0.547f, 0.536f, KIND_BUTTON, "btn_X.png", 1.25f},
            {"r", BTN_R, 0.754f, 0.536f, KIND_BUTTON, "btn_R.png", 1.25f},
            {"l", BTN_L, 0.664f, 0.735f, KIND_BUTTON, "btn_L.png", 1.25f},
    };

    /**
     * The controls the pad sends to the game. These are the ones the 手柄按键 switch hides (the gear and ＋ are
     * never in it, they are the way into this panel).
     */
    static final String[] GAME_CONTROLS = {"up", "down", "stick_l", "zr", "b", "y", "a", "x", "r", "l"};

    /** The two controls no switch ever hides: the gear opens the shell's own panel and ＋ is the game's menu key. */
    static boolean keep(String name) {
        return "settings".equals(name) || "plus".equals(name);
    }

    /** What a control's own geometry is; a saved PadLayout may replace fx, fy. */
    private static final class Ctl {
        final String name;
        final long bit;
        final int kind;
        final String png;
        Bitmap pic;
        final float defFx, defFy;
        final float defScale;
        float fx, fy;               // in force now: layout override or the default
        float scale;                // the touch size (default = the table's own; the size slider overrides it)
        float skinScale = 1f;       // the picture's drawn size, 10 %-300 %, never touches the hit area

        Ctl(String name, long bit, float fx, float fy, int kind, Bitmap pic, float defScale, String png) {
            this.name = name;
            this.bit = bit;
            this.defFx = fx;
            this.defFy = fy;
            this.fx = fx;
            this.fy = fy;
            this.kind = kind;
            this.png = png;
            this.pic = pic;
            this.defScale = defScale;
            this.scale = defScale;
        }
    }

    /** What the activity wants to hear from the pad: a control went down (rumble), and the editor's selection. */
    interface Callbacks {
        void onControlDown(String name, int kind);

        void onSelect(String name, int kind);
    }

    private final List<Ctl> controls = new ArrayList<>();
    private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.ANTI_ALIAS_FLAG);
    private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint namePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private int w, h;

    /** Opacity of the buttons and the sticks, 0..255 (60% = 153 by default): the 操控 page's slider. */
    private int padAlpha = 153;
    void setPadAlpha(int alpha) {
        int a = Math.max(0, Math.min(255, alpha));
        if (a == padAlpha) return;
        padAlpha = a;
        invalidate();
    }
    int padAlpha() { return padAlpha; }

    private long held;
    /**
     * 左摇杆: floating. A press anywhere the buttons are not puts the base under the finger at once (the whole
     * window, not just the left 40%), the stick's own place is hidden while it floats, the knob stays inside the
     * base, and on release the base jumps back to the player's layout position. Only the knob moves.
     */
    private boolean stickFloat;
    private float sfX, sfY;
    private final int[] stickPtr = {-1, -1};
    private final float[] stickDx = {0f, 0f}, stickDy = {0f, 0f};
    private final List<int[]> touches = new ArrayList<>();

    /** The player's own layout in force (empty = the built-in table). Replaced wholesale on save/cancel. */
    private PadLayout layout = PadLayout.empty();

    /**
     * The controls the 手柄按键 switch is hiding right now (empty = everything is drawn). Set by
     * {@link #setHiddenControls(java.util.Collection)}; the controls it names are neither drawn nor hit, and any
     * press they were holding is released.
     */
    private final java.util.Set<String> hidden = new java.util.HashSet<>();

    private boolean editMode;
    private final RectF editBox = new RectF();
    private final Paint boxPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private String selected;
    private int dragPtr = -1;
    private float grabDx, grabDy;

    void setOnSettings(Runnable r) {
        onSettings = r;
    }

    void setCallbacks(Callbacks c) {
        callbacks = c;
    }

    /** Apply a saved layout. */
    void setLayout(PadLayout l) {
        layout = l == null ? PadLayout.empty() : l.copy();
        applyLayout();
    }

    /** The layout in force now: the editor's exit persists this. */
    PadLayout currentLayout() {
        return layout.copy();
    }

    /** A saved entry per control the player touched; every other control keeps following the table. */
    private void applyLayout() {
        for (Ctl c : controls) {
            float[] v = layout.get(c.name);
            c.fx = (v == null || v[0] < 0f) ? c.defFx : v[0];
            c.fy = (v == null || v[1] < 0f) ? c.defFy : v[1];
            float ls = layout.scale(c.name);
            c.scale = ls <= 0f ? c.defScale : ls;
            c.skinScale = layout.skinScale(c.name);
        }
        invalidate();
    }

    /** The editor's mode: touches drag controls instead of pressing them, nothing is pushed to the host. */
    void setEditMode(boolean on) {
        editMode = on;
        selected = null;
        dragPtr = -1;
        if (on) cancelAll();
        invalidate();
    }

    boolean editMode() {
        return editMode;
    }

    /** 面板「操控 → 诊断日志」。默认开；关掉后只剩真正的异常（padInput threw 之类）。 */
    void setTraceLog(boolean on) {
        traceLog = on;
    }

    boolean traceLog() {
        return traceLog;
    }

    /**
     * Hide these controls until the next call (null or empty shows everything). Called by the activity for the
     * 手柄按键 switch: off = the ten game buttons go, the gear and ＋ stay. A control that goes away while it
     * is held is released at once, and nothing is hidden while the layout editor is up.
     */
    void setHiddenControls(java.util.Collection<String> names) {
        java.util.Set<String> next = new java.util.HashSet<>();
        if (names != null) {
            for (String n : names) {
                if (n == null || keep(n)) continue;
                if (find(n) != null) next.add(n);
            }
        }
        if (next.equals(hidden)) return;
        hidden.clear();
        hidden.addAll(next);
        if (traceLog) Log.i(TAG, "[scene] pad hides " + (next.isEmpty() ? "(nothing)" : next.toString()) + " (the gear and + stay)");
        releaseHidden();
        invalidate();
    }

    /** t127: the intro screens (movie → save splash → title card) show only the gear (settings), which opens this panel. */
    private boolean bootCover;

    void setBootCover(boolean on) { if (bootCover != on) { bootCover = on; invalidate(); } }

    private boolean hiddenNow(Ctl c) {
        if (bootCover && !editMode && !"settings".equals(c.name)) return true;
        return !editMode && hidden.contains(c.name);
    }

    /** Let go of everything the newly hidden controls were holding: their button bits and the floating stick's base. */
    private void releaseHidden() {
        long release = 0;
        boolean stick = false;
        for (Ctl c : controls) {
            if (!hiddenNow(c)) continue;
            if (c.kind == KIND_STICK) { stick = true; continue; }
            if (c.kind == KIND_DPAD) release |= BTN_UP | BTN_DOWN | BTN_LEFT | BTN_RIGHT;
            else release |= c.bit;
        }
        boolean stickZeroed = stick && (stickDx[0] != 0f || stickDy[0] != 0f || stickDx[1] != 0f || stickDy[1] != 0f);
        if (stick) {
            stickFloat = false;
            stickPtr[0] = stickPtr[1] = -1;
            stickDx[0] = stickDy[0] = stickDx[1] = stickDy[1] = 0f;
        }
        long before = held;
        held &= ~release;
        if (held != before || stickZeroed) push();
    }

    /** The editor's skin-size slider: only the selected control's picture changes (its hit area does not). */
    void setSelectedSkinScale(String name, float scale) {
        if (name == null) return;
        Ctl c = find(name);
        if (c == null) return;
        c.skinScale = PadLayout.clamp(scale, PadLayout.SKIN_MIN, PadLayout.SKIN_MAX);
        layout.putSkin(c.name, c.skinScale);
        invalidate();
    }

    /** The editor's size slider: the selected control's touch area. */
    void setSelectedScale(String name, float scale) {
        if (name == null) return;
        Ctl c = find(name);
        if (c == null) return;
        c.scale = PadLayout.clamp(scale, PadLayout.SCALE_MIN, PadLayout.SCALE_MAX);
        layout.putScale(c.name, c.scale);
        invalidate();
    }

    /** The touch size in force (for the editor's size slider). */
    float scaleOf(String name) {
        Ctl c = find(name);
        return c == null ? 1f : c.scale;
    }

    /** The current skin size of a control, for the editor's slider. */
    float skinScaleOf(String name) {
        Ctl c = find(name);
        return c == null ? 1f : c.skinScale;
    }

    /** A press inside the floating zone: the left third of the width, the lower two thirds of the height. */
    private boolean inStickZone(float x, float y) {
        return x >= 0f && x <= w / 3f && y >= h / 3f && y <= h;
    }

    /** A press inside the floating zone: the floating stick's base lands under the finger. */
    private void stickFloatStart(float x, float y, int id) {
        stickFloat = true;
        sfX = x;
        sfY = y;
        stickPtr[0] = id;
        stickDx[0] = 0f;
        stickDy[0] = 0f;
    }

    /**
     * Let go of everything (the settings panel is opening over the game): nothing stays held, no touch
     * stays routed, and the host is told at once, so the game does not see a stuck button while it waits.
     */
    void cancelAll() {
        held = 0;
        stickFloat = false;
        stickPtr[0] = stickPtr[1] = -1;
        stickDx[0] = stickDy[0] = stickDx[1] = stickDy[1] = 0f;
        touches.clear();
        dragPtr = -1;
        invalidate();
        push();
    }

    PadOverlay(Context c) {
        super(c);
        for (Object[] s : CTLS) {
            String png = (String) s[5];
            Bitmap pic = null;
            try (InputStream in = getContext().getAssets().open("skin/" + png)) {
                pic = BitmapFactory.decodeStream(in);
            } catch (Throwable t) {
                Log.w(TAG, "no skin/" + png + ": " + t);
            }
            controls.add(new Ctl((String) s[0], ((Number) s[1]).longValue(),
                    ((Number) s[2]).floatValue(), ((Number) s[3]).floatValue(),
                    ((Number) s[4]).intValue(), pic, ((Number) s[6]).floatValue(), png));
        }
        ringPaint.setStyle(Paint.Style.STROKE);
        ringPaint.setStrokeWidth(3f * getResources().getDisplayMetrics().density);
        ringPaint.setColor(0xFF6FCF73);
        namePaint.setColor(0xFFE6E6EA);
        namePaint.setTextSize(12f * getResources().getDisplayMetrics().density);
        namePaint.setAntiAlias(true);
        namePaint.setShadowLayer(3f, 0f, 1f, 0xFF000000);
        boxPaint.setStyle(Paint.Style.STROKE);
        boxPaint.setStrokeWidth(2f * getResources().getDisplayMetrics().density);
        boxPaint.setColor(0x996FCF73);
    }

    @Override
    protected void onSizeChanged(int width, int height, int oldw, int oldh) {
        w = width;
        h = height;
        if (oldw != 0 || oldh != 0) cancelAll();
    }

    private Ctl find(String name) {
        for (Ctl c : controls) if (c.name.equals(name)) return c;
        return null;
    }

    private int stickIndex(Ctl c) {
        return c.name.equals("stick_r") ? 1 : 0;
    }

    /** The control's default width before {@link Ctl#scale}; the stick is drawn much larger. */
    private float baseWidth(Ctl c) {
        if (c.kind == KIND_STICK) return 0.20f * w;
        return 0.045f * w;
    }

    private float ctlWidth(Ctl c) {
        return baseWidth(c) * c.scale;
    }

    private float cx(Ctl c) {
        return c.fx * w;
    }

    private float cy(Ctl c) {
        return c.fy * h;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (w == 0) return;
        paint.setAlpha(padAlpha);
        for (Ctl c : controls) {
            if (hiddenNow(c)) {
                if (editMode) {
                    float size = ctlWidth(c);
                    editBox.set(cx(c) - size / 2f, cy(c) - size / 2f, cx(c) + size / 2f, cy(c) + size / 2f);
                    canvas.drawRoundRect(editBox, size * 0.18f, size * 0.18f, boxPaint);
                }
                continue;
            }
            float size = ctlWidth(c);
            float skin = size * c.skinScale;
            float px = cx(c), py = cy(c);
            if (c.kind == KIND_DPAD) {
                for (int d = 0; d < 4; d++) {
                    float ox = (d == 2 ? -1 : d == 3 ? 1 : 0) * skin * 0.55f;
                    float oy = (d == 0 ? -1 : d == 1 ? 1 : 0) * skin * 0.55f;
                    draw(canvas, c.pic, px + ox, py + oy, skin, d == 2 ? 270f : d == 3 ? 90f : 0f);
                }
            } else if (c.kind == KIND_STICK) {
                float bx = px, by = py;
                if (stickFloat && stickPtr[0] >= 0) { bx = sfX; by = sfY; }
                draw(canvas, c.pic, bx, by, skin, 0f);
                Bitmap knob = loadKnob();
                if (knob != null) {
                    draw(canvas, knob, bx + stickDx[0] * skin * 0.30f, by + stickDy[0] * skin * 0.30f, skin * 0.42f, 0f);
                }
            } else {
                draw(canvas, c.pic, px, py, skin, 0f);
            }
        }
        if (editMode && selected != null) {
            Ctl c = find(selected);
            if (c != null) {
                float r = ctlWidth(c) * 0.66f;
                canvas.drawCircle(cx(c), cy(c), r, ringPaint);
                canvas.drawText(c.name, cx(c) - namePaint.measureText(c.name) / 2f, cy(c) - r - 6f, namePaint);
            }
        }
    }

    private Bitmap knob;

    private String skinDir = "skin";

    private Bitmap loadKnob() {
        if (knob != null) return knob;
        String dir = skinDir == null || skinDir.isEmpty() ? "skin" : skinDir;
        try (InputStream in = new java.io.FileInputStream(new java.io.File(getContext().getFilesDir(), "skins/" + dir + "/stick_knob.png"))) {
            knob = BitmapFactory.decodeStream(in);
        } catch (Throwable ignored) { }
        if (knob == null) {
            try (InputStream in = getContext().getAssets().open("skin/" + dir + "/stick_knob.png")) {
                knob = BitmapFactory.decodeStream(in);
            } catch (Throwable ignored) { }
        }
        if (knob == null) {
            try (InputStream in = getContext().getAssets().open("skin/stick_knob.png")) {
                knob = BitmapFactory.decodeStream(in);
            } catch (Throwable t) {
                Log.w(TAG, "no stick_knob: " + t);
            }
        }
        return knob;
    }

    private void draw(Canvas canvas, Bitmap pic, float cx, float cy, float size, float rotateDeg) {
        if (pic == null) return;
        float scale = size / pic.getWidth();
        float dw = pic.getWidth() * scale, dh = pic.getHeight() * scale;
        canvas.save();
        canvas.rotate(rotateDeg, cx, cy);
        canvas.drawBitmap(pic, null, new Rect((int) (cx - dw / 2), (int) (cy - dh / 2),
                (int) (cx + dw / 2), (int) (cy + dh / 2)), paint);
        canvas.restore();
    }

    private int hitIndex(float x, float y) {
        for (int i = 0; i < controls.size(); i++) {
            Ctl c = controls.get(i);
            if (hiddenNow(c)) continue;
            float r = ctlWidth(c) * 0.62f;
            float dx = x - cx(c), dy = y - cy(c);
            if (dx * dx + dy * dy <= r * r) return i;
        }
        return -1;
    }

    /**
     * The editor's own touch path: press a control selects it and starts a drag, moving drags it (its centre
     * is written into the draft layout), and nothing is pushed to the host. A touch on empty space neither
     * selects nor drags.
     */
    private boolean editTouch(MotionEvent e) {
        int action = e.getActionMasked();
        int idx = e.getActionIndex();
        int id = e.getPointerId(idx);
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
            float x = e.getX(idx), y = e.getY(idx);
            int i = hitIndex(x, y);
            if (i < 0) return true;
            Ctl c = controls.get(i);
            selected = c.name;
            dragPtr = id;
            grabDx = x - cx(c);
            grabDy = y - cy(c);
            if (callbacks != null) callbacks.onSelect(c.name, c.kind);
            invalidate();
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            int p = -1;
            for (int i = 0; i < e.getPointerCount(); i++) if (e.getPointerId(i) == dragPtr) p = i;
            if (p >= 0) {
                Ctl c = find(selected);
                if (c != null && w > 0 && h > 0) {
                    float fx = Math.max(0.06f, Math.min(0.94f, (e.getX(p) - grabDx) / w));
                    float fy = Math.max(0.06f, Math.min(0.94f, (e.getY(p) - grabDy) / h));
                    layout.put(c.name, fx, fy);
                    applyLayout();
                    invalidate();
                }
            }
            return true;
        }
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP
                || action == MotionEvent.ACTION_CANCEL) {
            dragPtr = -1;
            return true;
        }
        return true;
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (editMode) return editTouch(e);

        // The system's back gesture starts at a screen edge and must reach the system, not the pad. A control that
        // reaches into the band still wins (the gear sits at fx=0.10). The band only hands back touches that hit nothing.
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            float edge = 24f * getResources().getDisplayMetrics().density;
            if (hitIndex(e.getX(), e.getY()) < 0 && (e.getX() < edge || e.getX() > w - edge)) {
                return false;
            }
        }

        int action = e.getActionMasked();
        int idx = e.getActionIndex();
        int id = e.getPointerId(idx);

        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
            float x = e.getX(idx), y = e.getY(idx);
            int i = hitIndex(x, y);
            if (i >= 0) {
                Ctl c = controls.get(i);
                if (c.name.equals("settings") && onSettings != null) {
                    onSettings.run();
                    return true;
                }
                if (callbacks != null) callbacks.onControlDown(c.name, c.kind);
                if (c.kind == KIND_STICK) {
                    int s = stickIndex(c);
                    if (s == 0) stickFloatStart(x, y, id);
                    else { stickPtr[s] = id; stickDx[s] = 0f; stickDy[s] = 0f; }
                } else if (c.kind == KIND_DPAD) {
                    float dx = x - cx(c), dy = y - cy(c);
                    held |= Math.abs(dx) > Math.abs(dy)
                            ? (dx > 0 ? BTN_RIGHT : BTN_LEFT)
                            : (dy > 0 ? BTN_DOWN : BTN_UP);
                } else {
                    held |= c.bit;
                }
            } else if (stickPtr[0] < 0 && !hidden.contains("stick_l") && inStickZone(x, y)) {
                // 左摇杆: a press in the floating zone (left 1/3 wide, lower 2/3 high) that misses every button
                // becomes the floating stick. Anywhere else the finger goes to the game's own touch screen.
                stickFloatStart(x, y, id);
            } else {
                touches.add(new int[]{id, (int) x, (int) y});
            }
            invalidate();
            push();
            return true;
        }

        if (action == MotionEvent.ACTION_MOVE) {
            for (int p = 0; p < e.getPointerCount(); p++) {
                int pid = e.getPointerId(p);
                float x = e.getX(p), y = e.getY(p);
                for (int s = 0; s < 2; s++) {
                    if (stickPtr[s] == pid) {
                        Ctl c = find(s == 0 ? "stick_l" : "stick_r");
                        if (c != null) {
                            boolean fl = s == 0 && stickFloat;
                            float bx = fl ? sfX : cx(c), by = fl ? sfY : cy(c);
                            float r = ctlWidth(c) * 0.30f;
                            float dx = (x - bx) / r, dy = (y - by) / r;
                            float len = (float) Math.sqrt(dx * dx + dy * dy);
                            if (len > 1f) { dx /= len; dy /= len; }
                            stickDx[s] = dx;
                            stickDy[s] = dy;
                        }
                    }
                }
                for (int[] t : touches) if (t[0] == pid) { t[1] = (int) x; t[2] = (int) y; }
            }
            invalidate();
            push();
            return true;
        }

        if (action == MotionEvent.ACTION_CANCEL) {
            held = 0;
            stickDx[0] = stickDy[0] = stickDx[1] = stickDy[1] = 0f;
            stickPtr[0] = stickPtr[1] = -1;
            stickFloat = false;
            touches.clear();
            invalidate();
            push();
            return true;
        }

        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP) {
            if (stickFloat && stickPtr[0] == id) {
                stickPtr[0] = -1;
                stickFloat = false;
                stickDx[0] = 0f;
                stickDy[0] = 0f;
            }
            int i = hitIndex(e.getX(idx), e.getY(idx));
            if (i >= 0) {
                Ctl c = controls.get(i);
                if (c.kind == KIND_STICK) {
                    int s = stickIndex(c);
                    if (stickPtr[s] == id) { stickPtr[s] = -1; stickDx[s] = 0f; stickDy[s] = 0f; }
                } else if (c.kind == KIND_DPAD) {
                    held &= ~(BTN_UP | BTN_DOWN | BTN_LEFT | BTN_RIGHT);
                } else {
                    held &= ~c.bit;
                }
            }
            for (int j = touches.size() - 1; j >= 0; j--) if (touches.get(j)[0] == id) touches.remove(j);
            if (action == MotionEvent.ACTION_UP) {
                held = 0;
                stickFloat = false;
                stickDx[0] = stickDy[0] = stickDx[1] = stickDy[1] = 0f;
                touches.clear();
            }
            invalidate();
            push();
            return true;
        }
        return true;
    }

    private static final long TAP_HOLD_MS = 150;

    void tapGameButton(long bit) {
        tapPress(bit);
    }

    private void tapPress(long bit) {
        held |= bit;
        push();
        invalidate();
        postDelayed(() -> {
            held &= ~bit;
            push();
            invalidate();
        }, TAP_HOLD_MS);
    }

    private void push() {
        int n = touches.size();
        int[] ids = new int[n];
        float[] xs = new float[n];
        float[] ys = new float[n];
        for (int i = 0; i < n; i++) {
            int[] t = touches.get(i);
            ids[i] = t[0] & 15;
            xs[i] = t[1];
            ys[i] = t[2];
        }
        int lx = (int) (stickDx[0] * STICK_MAX), ly = (int) (-stickDy[0] * STICK_MAX);
        int rx = (int) (stickDx[1] * STICK_MAX), ry = (int) (-stickDy[1] * STICK_MAX);
        try {
            com.nx.android.game.Native.padInput(held, lx, ly, rx, ry, ids, xs, ys);
        } catch (Throwable t) {
            Log.w(TAG, "padInput threw", t);
        }
    }

    private Runnable onSettings;
    private Callbacks callbacks;
    private boolean traceLog = true;
}
