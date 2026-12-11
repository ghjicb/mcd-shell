package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;

import java.util.ArrayList;
import java.util.List;

/**
 * The settings panel the gear (skin/btn_settings.png, PadOverlay's "settings" control) opens over the game:
 * a card in the middle of the screen, one section at a time. Three sections, ten rows:
 *
 * <ul>
 *   <li>画面: 分辨率 (底座 1080p / 掌机 720p) and 帧率 (自动 / 120 / 60 / 30).</li>
 *   <li>操控: 显示 FPS / 按键布局 / 按键震动 / 手柄按键 / 按键不透明度.</li>
 *   <li>其他: 导出存档 / 导入存档 / 诊断日志.</li>
 * </ul>
 *
 * <p>While the panel is up the activity hides the gamepad and tells the host the game waits
 * ({@code Native.hold(true)}); closing it restores both. Every row shows its current value as the lit chip,
 * and the footer reports what actually happened to the last tap ("立即生效" vs "重开游戏后生效").
 */
final class SettingsPanel extends View {

    private static final String TAG = "McdSettingsPanel";

    /** What a tap on a row means; the activity performs it (it owns the host calls and the SurfaceView). */
    interface Listener {
        String onOpMode(int docked);

        String onFpsPin(int fps);

        /** 操控: the frame-rate readout in the corner. */
        String onFpsDisplay(boolean on);

        /** 操控: a tap on a control vibrates. */
        String onRumble(boolean on);

        /** 操控: the drawn pad: off = no game buttons at all, only the gear and ＋. */
        String onPadShown(boolean on);

        /** 操控: 按键不透明度, 0..255 (153 = 60%); called while the slider is dragged and once more on release. */
        String onPadAlpha(int alpha);

        /** 其他: write files/save into a zip under /storage/emulated/0/Download. */
        String onSaveExport();

        /** 其他: unpack a save zip back into files/save. */
        String onSaveImport();

        /** 其他: 诊断日志 (the [scene]/[touch] lines). */
        String onTouchTrace(boolean on);

        /** 操控: leave the panel for the layout editor; called with the panel closing behind it. */
        void onEditLayout();

        void onClose();
    }

    private static final int KIND_OPMODE = 1, KIND_FPS = 3;
    private static final int KIND_FPS_DISPLAY = 4, KIND_RUMBLE = 5, KIND_LAYOUT = 6, KIND_PAD_ALPHA = 7;
    private static final int KIND_PAD_SHOWN = 13;
    private static final int KIND_TOUCH_TRACE = 12;
    private static final int KIND_SAVE_EXPORT = 15, KIND_SAVE_IMPORT = 16;

    /** The panel's three sections; the header shows them as tabs and draws the active one's rows. */
    static final int SECTION_SCREEN = 0, SECTION_CONTROLS = 1, SECTION_OTHER = 2;
    /** The largest section's row count (操控, 5 rows): the card is sized for this so all three tabs match. */
    private static final int MAX_ROWS = 5;
    private static final String[] SECTION_LABELS = {"画面", "操控", "其他"};

    private static final class Row {
        final int kind;
        final String title;
        final String[] opts;
        final boolean[] enabled;
        final String note;
        int current;

        Row(int kind, String title, String[] opts, boolean[] enabled, int current, String note) {
            this.kind = kind;
            this.title = title;
            this.opts = opts;
            this.enabled = enabled;
            this.current = current;
            this.note = note;
        }
    }

    private static final class Chip {
        final RectF rect = new RectF();
        int row;
        int index;
        boolean enabled;
    }

    private final ShellSettings settings;
    private final Listener listener;

    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint cardPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint titlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint headPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint notePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipText = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipTextOn = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipTextOff = new Paint(Paint.ANTI_ALIAS_FLAG);

    private final List<Row> rows = new ArrayList<>();
    private final List<Chip> chips = new ArrayList<>();

    private final RectF card = new RectF();
    private final RectF closeRect = new RectF();
    private final RectF footerRect = new RectF();
    // t43: the body scrolls. The header, the tabs and the footer stay put; the rows move under them.
    private float scrollY, maxScroll;
    private float dragStartY, dragStartScroll;
    private boolean scrolling;

    private float cardPad = 22, headerH = 52, footerH = 46, rowHeight = 76, tabsH = 40;
    /** The 按键不透明度 slider's track (only laid out when that row exists) and the value being dragged. */
    private final RectF alphaTrack = new RectF();
    private int alphaValue = 153;
    private boolean alphaDragging;
    private final RectF[] tabRect = {new RectF(), new RectF(), new RectF()};

    private int section = SECTION_SCREEN;

    private String status;
    private int w, h;

    SettingsPanel(Context c, ShellSettings settings, Listener listener) {
        super(c);
        this.settings = settings;
        this.listener = listener;
        this.alphaValue = settings.padAlpha();
        setClickable(true);
        setFocusable(true);
        setBackgroundColor(Color.TRANSPARENT);
        paintSetup();
        rebuild();
    }

    private float dp(float v) {
        return v * getResources().getDisplayMetrics().density;
    }

    private void paintSetup() {
        float d = getResources().getDisplayMetrics().density;
        bgPaint.setColor(0xB4000000);
        cardPaint.setColor(0xF01A1A1E);
        borderPaint.setColor(0xFF3C3C46);
        borderPaint.setStyle(Paint.Style.STROKE);
        borderPaint.setStrokeWidth(1.5f * d);

        headPaint.setColor(0xFFF2F2F5);
        headPaint.setTextSize(22 * d);
        headPaint.setTypeface(Typeface.DEFAULT_BOLD);

        titlePaint.setColor(0xFFF2F2F5);
        titlePaint.setTextSize(16 * d);

        notePaint.setColor(0xFF9A9AA4);
        notePaint.setTextSize(12 * d);
        notePaint.setAntiAlias(true);

        chipText.setTextSize(14 * d);
        chipText.setColor(0xFFE6E6EA);
        chipTextOn.setTextSize(14 * d);
        chipTextOn.setColor(0xFF10240F);
        chipTextOn.setTypeface(Typeface.DEFAULT_BOLD);
        chipTextOff.setTextSize(14 * d);
        chipTextOff.setColor(0xFF5E5E66);
        chipPaint.setStyle(Paint.Style.FILL);
    }

    private void rebuild() {
        rows.clear();
        if (section == SECTION_CONTROLS) rebuildControls();
        else if (section == SECTION_OTHER) rebuildOther();
        else rebuildScreen();
        status = null;
        if (w > 0) layoutCard();
        else chips.clear();
    }

    /** Section 画面: 分辨率 / 帧率. */
    private void rebuildScreen() {
        rows.add(new Row(KIND_OPMODE, "分辨率",
                new String[]{"底座 1080p", "掌机 720p"},
                new boolean[]{true, true},
                settings.opMode() == 1 ? 0 : 1,
                "底座 1080p / 掌机 720p；画面尺寸没变就重开游戏"));
        rows.add(new Row(KIND_FPS, "帧率",
                ShellSettings.FPS_LABELS,
                new boolean[]{true, true, true, true},
                settings.fpsIndex(),
                "host 生效：" + settings.fpsEffectiveLabel() + "；120 实验档需重开游戏"));
    }

    /** Section 操控: 显示 FPS / 按键布局 / 按键震动 / 手柄按键 / 按键不透明度. */
    private void rebuildControls() {
        rows.add(new Row(KIND_FPS_DISPLAY, "显示 FPS",
                new String[]{"关", "开"},
                new boolean[]{true, true},
                settings.fpsOverlay() ? 1 : 0,
                "右上角叠加帧率；数据来自 perfSample，每 0.5 秒刷新，不挡按键"));
        rows.add(new Row(KIND_LAYOUT, "按键布局",
                new String[]{"调整…"},
                new boolean[]{true},
                0,
                "进入编辑：拖动按键改位置，拖窗口可移开；" + settings.layoutLabel()));
        rows.add(new Row(KIND_RUMBLE, "按键震动",
                new String[]{"关", "开"},
                new boolean[]{true, true},
                settings.rumble() ? 1 : 0,
                "按下按键短震 15 ms；左摇杆不触发"));
        rows.add(new Row(KIND_PAD_SHOWN, "手柄按键",
                new String[]{"开", "关"},
                new boolean[]{true, true},
                settings.padShown() ? 0 : 1,
                "关掉后屏幕上一个游戏按键都不画（齿轮和 ＋ 保留，那是面板入口）"));
        rows.add(new Row(KIND_PAD_ALPHA, "按键不透明度",
                new String[]{""},
                new boolean[]{true},
                0,
                "拖动滑块调节全局按键透明度；0% 完全看不见，但按位置仍有效"));
    }

    /** Section 其他: 导出存档 / 导入存档 / 诊断日志. */
    private void rebuildOther() {
        rows.add(new Row(KIND_SAVE_EXPORT, "导出存档",
                new String[]{"导出"},
                new boolean[]{true},
                0,
                "把 files/save 压成一个 zip 放进「下载」；文件名带时间戳"));
        rows.add(new Row(KIND_SAVE_IMPORT, "导入存档",
                new String[]{"导入"},
                new boolean[]{true},
                0,
                "从「下载」里取最新的 MCD-存档-*.zip 解回 files/save；同名文件会被覆盖"));
        rows.add(new Row(KIND_TOUCH_TRACE, "诊断日志",
                new String[]{"关", "开"},
                new boolean[]{true, true},
                settings.touchTrace() ? 1 : 0,
                "在 logcat 打 [scene]/[touch] 现场行（滑动时才有）；摇杆或按键发疯时打开来定位"));
    }

    /** Which section the panel shows next; the activity uses it when it comes back from the layout editor. */
    void showSection(int s) {
        section = s == SECTION_CONTROLS ? SECTION_CONTROLS : s == SECTION_OTHER ? SECTION_OTHER : SECTION_SCREEN;
        scrollY = 0f;
    }

    /** The activity calls this when the gear is tapped (after it hid the gamepad and held the game). */
    void open() {
        scrollY = 0f;
        rebuild();
        layoutCard();
        setVisibility(VISIBLE);
        invalidate();
    }

    /** The activity calls this on close (it shows the gamepad again and lets the game run). */
    void close() {
        setVisibility(GONE);
        status = null;
    }

    /** A line the activity wants the player to see. */
    void setStatus(String text) {
        status = text;
        invalidate();
    }

    @Override
    protected void onSizeChanged(int width, int height, int oldw, int oldh) {
        w = width;
        h = height;
        layoutCard();
    }

    private void layoutCard() {
        chips.clear();
        if (w == 0) return;
        cardPad = dp(22);
        headerH = dp(52);
        tabsH = dp(38);
        footerH = dp(46);
        rowHeight = dp(76);
        float chipGap = dp(8), chipPad = dp(15), needed = 0;
        for (Row r : rows) {
            float rowNeed = titlePaint.measureText(r.title) + dp(14);
            for (String opt : r.opts) rowNeed += chipText.measureText(opt) + chipPad * 2 + chipGap;
            needed = Math.max(needed, rowNeed);
        }
        float tabsNeed = 0;
        for (String t : SECTION_LABELS) tabsNeed += Math.max(chipText.measureText(t) + chipPad * 2, dp(84)) + chipGap;
        needed = Math.max(needed, tabsNeed);
        float cardW = Math.min(w * 0.94f, Math.max(w * 0.74f, needed + cardPad * 2));
        // A fixed card height for every section: 画面(2 rows), 操控(5) and 其他(3) used to size the card to their own
        // row count, so the three tabs came out different heights. Size it for the largest section so all three match.
        float cardH = Math.min(h * 0.9f, headerH + tabsH + rowHeight * MAX_ROWS + footerH);
        float bodyTop = card.top + headerH + tabsH + dp(4);
        float bodyBottom = card.top + cardH - footerH;
        maxScroll = Math.max(0f, rowHeight * rows.size() - Math.max(0f, bodyBottom - bodyTop));
        float left = (w - cardW) / 2f;
        float top = (h - cardH) / 2f;
        card.set(left, top, left + cardW, top + cardH);
        closeRect.set(card.right - cardPad - dp(58), card.top + headerH * 0.22f,
                card.right - cardPad, card.top + headerH * 0.78f);
        footerRect.set(card.left + cardPad, card.bottom - footerH, card.right - cardPad, card.bottom - dp(4));

        float tx = card.left + cardPad;
        float tabsTop = card.top + headerH + dp(2);
        for (int i = 0; i < SECTION_LABELS.length; i++) {
            float tw = Math.max(chipText.measureText(SECTION_LABELS[i]) + chipPad * 2, dp(84));
            tabRect[i].set(tx, tabsTop, tx + tw, tabsTop + dp(28));
            tx += tw + chipGap;
        }

        float y = card.top + headerH + tabsH + dp(4);
        boolean haveAlpha = false;
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            float cy = y + rowHeight * 0.40f;
            if (r.kind == KIND_PAD_ALPHA) {
                float titleW = titlePaint.measureText(r.title) + dp(18);
                float knob = dp(11);
                alphaTrack.set(card.left + cardPad + titleW, cy - dp(3),
                        card.right - cardPad - knob * 2 - dp(8), cy + dp(3));
                haveAlpha = true;
                y += rowHeight;
                continue;
            }
            float right = card.right - cardPad;
            for (int k = r.opts.length - 1; k >= 0; k--) {
                float tw = chipText.measureText(r.opts[k]) + chipPad * 2;
                Chip c = new Chip();
                c.row = i;
                c.index = k;
                c.enabled = r.enabled[k];
                c.rect.set(right - tw, cy - dp(16), right, cy + dp(16));
                chips.add(c);
                right -= tw + chipGap;
            }
            y += rowHeight;
        }
        if (!haveAlpha) alphaTrack.setEmpty();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (w == 0) return;
        canvas.drawRect(0, 0, w, h, bgPaint);
        float pad = cardPad;
        float radius = dp(16);
        canvas.drawRoundRect(card, radius, radius, cardPaint);
        canvas.drawRoundRect(card, radius, radius, borderPaint);

        canvas.drawText(SECTION_LABELS[section], card.left + pad, card.top + headerH * 0.68f, headPaint);
        for (int i = 0; i < SECTION_LABELS.length; i++) {
            boolean on = i == section;
            chipPaint.setColor(on ? 0xFF6FCF73 : 0xFF2E2E36);
            canvas.drawRoundRect(tabRect[i], dp(9), dp(9), chipPaint);
            Paint tp = on ? chipTextOn : chipText;
            float twi = tp.measureText(SECTION_LABELS[i]);
            canvas.drawText(SECTION_LABELS[i], tabRect[i].centerX() - twi / 2f, tabRect[i].centerY() + dp(5), tp);
        }
        chipPaint.setColor(0xFF2E2E36);
        canvas.drawRoundRect(closeRect, dp(9), dp(9), chipPaint);
        float tw = chipText.measureText("关闭");
        canvas.drawText("关闭", closeRect.centerX() - tw / 2, closeRect.centerY() + dp(5), chipText);

        borderPaint.setColor(0x33FFFFFF);
        canvas.drawLine(card.left + pad, card.top + headerH - dp(4), card.right - pad, card.top + headerH - dp(4), borderPaint);
        borderPaint.setColor(0xFF3C3C46);

        float bodyTop = card.top + headerH + tabsH + dp(4);
        int bodySave = canvas.save();
        canvas.clipRect(card.left + dp(4), bodyTop, card.right - dp(4), footerRect.top);
        canvas.translate(0, -scrollY);
        float y = bodyTop;
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            float cy = y + rowHeight * 0.40f;
            canvas.drawText(r.title, card.left + pad, cy + dp(5), titlePaint);

            canvas.save();
            canvas.clipRect(card.left + pad, y + rowHeight * 0.60f, card.right - pad, y + rowHeight * 0.99f);
            canvas.drawText(r.note, card.left + pad, y + rowHeight * 0.86f, notePaint);
            canvas.restore();

            if (r.kind == KIND_PAD_ALPHA) {
                drawAlphaSlider(canvas, cy);
                y += rowHeight;
                continue;
            }
            for (Chip c : chips) {
                if (c.row != i || c.index < 0 || c.index >= r.opts.length) continue;
                boolean on = c.index == r.current;
                chipPaint.setColor(!c.enabled ? 0xFF232328 : on ? 0xFF6FCF73 : 0xFF2E2E36);
                canvas.drawRoundRect(c.rect, dp(9), dp(9), chipPaint);
                Paint tp = !c.enabled ? chipTextOff : on ? chipTextOn : chipText;
                float cw = tp.measureText(r.opts[c.index]);
                canvas.drawText(r.opts[c.index], c.rect.centerX() - cw / 2, c.rect.centerY() + dp(5), tp);
            }
            y += rowHeight;
        }

        canvas.restoreToCount(bodySave);
        borderPaint.setColor(0x26FFFFFF);
        canvas.drawLine(card.left + pad, footerRect.top, card.right - pad, footerRect.top, borderPaint);
        borderPaint.setColor(0xFF3C3C46);
        Paint fp = status != null ? chipText : notePaint;
        String text = status != null ? status
                : "改动已保存；标 120 实验 / 分辨率 的项目可能要重开游戏。";
        drawWrapped(canvas, text, card.left + pad, footerRect.top + dp(18), card.right - card.left - pad * 2,
                fp, dp(15), 2);
    }

    private void drawAlphaSlider(Canvas canvas, float cy) {
        if (alphaTrack.isEmpty()) return;
        float t = Math.max(0f, Math.min(1f, alphaValue / 255f));
        float knobX = alphaTrack.left + (alphaTrack.right - alphaTrack.left) * t;
        chipPaint.setColor(0xFF232328);
        canvas.drawRoundRect(alphaTrack, dp(4), dp(4), chipPaint);
        RectF filled = new RectF(alphaTrack.left, alphaTrack.top, knobX, alphaTrack.bottom);
        chipPaint.setColor(0xFF6FCF73);
        canvas.drawRoundRect(filled, dp(4), dp(4), chipPaint);
        chipPaint.setColor(0xFFEDEDED);
        canvas.drawCircle(knobX, cy, dp(11), chipPaint);
        String pct = Math.round(t * 100f) + "%";
        float pw = chipText.measureText(pct);
        canvas.drawText(pct, alphaTrack.right + dp(18), cy + dp(5), chipText);
    }

    private void drawWrapped(Canvas canvas, String text, float x, float y, float width, Paint p, float lineH, int maxLines) {
        if (p.measureText(text) <= width) {
            canvas.drawText(text, x, y, p);
            return;
        }
        int start = 0, line = 0;
        while (start < text.length() && line < maxLines) {
            int end = start;
            while (end < text.length() && p.measureText(text, start, end + 1) <= width) end++;
            if (end == start) end = start + 1;
            canvas.drawText(text, start, end, x, y + line * lineH, p);
            start = end;
            line++;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        int action = e.getActionMasked();
        if (w == 0) return true;
        float x = e.getX(), y = e.getY();
        if (action == MotionEvent.ACTION_DOWN) {
            dragStartY = y;
            dragStartScroll = scrollY;
            scrolling = false;
        }
        float ty = y + scrollY;
        if (!alphaTrack.isEmpty() && !alphaDragging
                && action == MotionEvent.ACTION_DOWN
                && ty >= alphaTrack.top - dp(26) && ty <= alphaTrack.bottom + dp(26)
                && x >= alphaTrack.left - dp(22) && x <= alphaTrack.right + dp(52)) {
            alphaDragging = true;
        }
        if (alphaDragging) {
            if (action == MotionEvent.ACTION_MOVE || action == MotionEvent.ACTION_DOWN) {
                float t = (x - alphaTrack.left) / Math.max(1f, alphaTrack.right - alphaTrack.left);
                int v = Math.round(Math.max(0f, Math.min(1f, t)) * 255f);
                if (v != alphaValue) {
                    alphaValue = v;
                    listener.onPadAlpha(v);
                    invalidate();
                }
                return true;
            }
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                alphaDragging = false;
                listener.onPadAlpha(alphaValue);   // 松手时落一次，确保写进 SharedPreferences
                invalidate();
                return true;
            }
        }
        if (action == MotionEvent.ACTION_MOVE && !alphaDragging && maxScroll > 0f) {
            float dy = y - dragStartY;
            if (!scrolling && Math.abs(dy) > dp(8)) scrolling = true;
            if (scrolling) {
                scrollY = Math.max(0f, Math.min(maxScroll, dragStartScroll - dy));
                invalidate();
                return true;
            }
        }
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            scrolling = false;
        }
        if (action != MotionEvent.ACTION_DOWN) return true;
        if (closeRect.contains(x, y)) {
            listener.onClose();
            return true;
        }
        for (int i = 0; i < tabRect.length; i++) {
            if (tabRect[i].contains(x, y)) {
                if (section != i) {
                    section = i;
                    scrollY = 0f;
                    rebuild();
                    layoutCard();
                    invalidate();
                }
                return true;
            }
        }
        Chip hit = null;
        for (Chip c : chips) {
            if (c.enabled && c.rect.contains(x, ty)) {
                hit = c;
                break;
            }
        }
        if (hit == null) return true;
        if (hit.row < 0 || hit.row >= rows.size()) return true;
        Row r = rows.get(hit.row);
        if (hit.index < 0 || hit.index >= r.opts.length) return true;
        String msg = null;
        try {
            switch (r.kind) {
                case KIND_OPMODE:
                    msg = listener.onOpMode(hit.index == 1 ? 0 : 1);
                    break;
                case KIND_FPS:
                    msg = listener.onFpsPin(ShellSettings.FPS_STEPS[hit.index]);
                    break;
                case KIND_FPS_DISPLAY:
                    msg = listener.onFpsDisplay(hit.index == 1);
                    break;
                case KIND_RUMBLE:
                    msg = listener.onRumble(hit.index == 1);
                    break;
                case KIND_TOUCH_TRACE:
                    msg = listener.onTouchTrace(hit.index == 1);
                    break;
                case KIND_PAD_SHOWN:
                    msg = listener.onPadShown(hit.index == 0);   // chip 0 is 「开」
                    break;
                case KIND_SAVE_EXPORT:
                    msg = listener.onSaveExport();
                    break;
                case KIND_SAVE_IMPORT:
                    msg = listener.onSaveImport();
                    break;
                case KIND_LAYOUT:
                    listener.onEditLayout();
                    return true;
                default:
                    break;
            }
        } catch (Throwable t) {
            Log.w(TAG, "row " + r.kind + " threw", t);
            msg = "操作失败：" + t;
        }
        rebuild();
        if (msg != null) status = msg;
        invalidate();
        return true;
    }
}
