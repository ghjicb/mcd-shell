package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.View;

/**
 * The 「按键布局」editor's floating window: it can be dragged anywhere, and the controls on the gamepad are
 * dragged to move them (that path lives in {@link PadOverlay#setEditMode}). When a control is selected it grows
 * two sliders — 按键大小 (the touch area) and 皮肤大小 (only the picture) — plus a 取消 / 保存 row.
 *
 * <p>Everything here is a draft: dragging and the sliders write into the gamepad's draft layout, 保存 hands it to
 * {@code ShellSettings}, 取消 restores the snapshot the activity took when the editor opened.
 *
 * <p>The window is one View and it does not dim the screen: any touch outside the card goes through to the
 * gamepad beneath (returning false from {@code onTouchEvent}), so the player can see and drag every control
 * while the window floats over them.
 */
final class LayoutEditor extends View {

    interface Listener {
        /** 按键大小 slider moved: the selected control's touch area. */
        void onScale(float scale);

        /** 皮肤大小 slider moved: the selected control's picture only. */
        void onSkinScale(float scale);

        void onSave();

        void onCancel();
    }

    private final PadOverlay pad;
    private final Listener listener;

    private final Paint cardPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint titlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint notePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipText = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint chipTextOn = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sliderTrack = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sliderFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sliderKnob = new Paint(Paint.ANTI_ALIAS_FLAG);

    private final RectF card = new RectF();
    private final RectF saveBtn = new RectF();
    private final RectF cancelBtn = new RectF();
    private final RectF sizeSlider = new RectF();
    private final RectF sizeSliderHit = new RectF();
    private final RectF skinSlider = new RectF();
    private final RectF skinSliderHit = new RectF();

    private int w, h;
    private boolean draggingCard, draggingSize, draggingSkin;
    private float grabX, grabY;
    private String selected;
    private float scale = 1f;
    private float skinScale = 1f;
    private String status;

    LayoutEditor(Context c, PadOverlay pad, Listener listener) {
        super(c);
        this.pad = pad;
        this.listener = listener;
        setClickable(true);
        float d = getResources().getDisplayMetrics().density;
        cardPaint.setColor(0xF018181C);
        borderPaint.setColor(0xFF3C3C46);
        borderPaint.setStyle(Paint.Style.STROKE);
        borderPaint.setStrokeWidth(1.5f * d);
        titlePaint.setColor(0xFFF2F2F5);
        titlePaint.setTextSize(17 * d);
        titlePaint.setTypeface(Typeface.DEFAULT_BOLD);
        notePaint.setColor(0xFFA9A9B3);
        notePaint.setTextSize(12 * d);
        notePaint.setAntiAlias(true);
        chipPaint.setStyle(Paint.Style.FILL);
        chipText.setTextSize(14 * d);
        chipText.setColor(0xFFE6E6EA);
        chipText.setAntiAlias(true);
        chipTextOn.setTextSize(14 * d);
        chipTextOn.setColor(0xFF10240F);
        chipTextOn.setTypeface(Typeface.DEFAULT_BOLD);
        chipTextOn.setAntiAlias(true);
        sliderTrack.setColor(0xFF34343C);
        sliderFill.setColor(0xFF6FCF73);
        sliderKnob.setColor(0xFFF2F2F5);
    }

    private float dp(float v) {
        return v * getResources().getDisplayMetrics().density;
    }

    /** Start editing: no selection yet, the window at a comfortable place. */
    void open() {
        draggingCard = draggingSize = draggingSkin = false;
        grabX = grabY = 0f;
        selected = null;
        scale = 1f;
        skinScale = 1f;
        status = null;
        setVisibility(VISIBLE);
        layoutCard(true);
        invalidate();
    }

    void close() {
        setVisibility(GONE);
    }

    /** The gamepad selected a control by touch: grow the sliders, at that control's current sizes. */
    void setSelected(String name) {
        selected = name;
        scale = pad == null || name == null ? 1f : pad.scaleOf(name);
        skinScale = pad == null || name == null ? 1f : pad.skinScaleOf(name);
        layoutCard(false);
        invalidate();
    }

    String selectedName() {
        return selected;
    }

    private float cardHeight() {
        float h = dp(38) + dp(20) + dp(12);   // title + hint
        if (selected != null) h += (dp(20) + dp(14) + dp(16) + dp(12)) * 2;   // two slider blocks
        h += dp(8) + dp(36) + dp(10);         // save / cancel row
        return h;
    }

    private void layoutCard(boolean place) {
        if (w == 0) return;
        float cardW = Math.min(w * 0.40f, dp(440));
        float cardH = cardHeight();
        if (place) {
            float left = w - dp(8) - cardW;
            float top = h - dp(8) - cardH;
            card.set(left, top, left + cardW, top + cardH);
        } else {
            card.set(card.left, card.top, card.left + cardW, card.top + cardH);
            clampCard();
        }
        float pad2 = dp(14);
        // sliders
        if (selected != null) {
            float y = card.top + dp(38) + dp(20) + dp(12) + dp(6);
            sizeSlider.set(card.left + pad2, y, card.right - pad2, y + dp(14));
            sizeSliderHit.set(sizeSlider.left - dp(12), sizeSlider.top - dp(16), sizeSlider.right + dp(12), sizeSlider.bottom + dp(16));
            y += dp(20) + dp(14) + dp(16) + dp(2);
            skinSlider.set(card.left + pad2, y, card.right - pad2, y + dp(14));
            skinSliderHit.set(skinSlider.left - dp(12), skinSlider.top - dp(16), skinSlider.right + dp(12), skinSlider.bottom + dp(16));
        } else {
            sizeSlider.setEmpty(); sizeSliderHit.setEmpty();
            skinSlider.setEmpty(); skinSliderHit.setEmpty();
        }
        // save / cancel row
        float bw = (card.width() - pad2 * 3) / 2f;
        float by = card.bottom - dp(8) - dp(36);
        cancelBtn.set(card.left + pad2, by, card.left + pad2 + bw, by + dp(36));
        saveBtn.set(card.right - pad2 - bw, by, card.right - pad2, by + dp(36));
    }

    private void clampCard() {
        if (card.left < 0) card.offset(-card.left, 0);
        if (card.top < 0) card.offset(0, -card.top);
        if (card.right > w) card.offset(w - card.right, 0);
        if (card.bottom > h) card.offset(0, h - card.bottom);
    }

    @Override
    protected void onSizeChanged(int width, int height, int oldw, int oldh) {
        w = width;
        h = height;
        if (getVisibility() == VISIBLE) layoutCard(true);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (w == 0) return;
        float radius = dp(14);
        canvas.drawRoundRect(card, radius, radius, cardPaint);
        canvas.drawRoundRect(card, radius, radius, borderPaint);

        float pad2 = dp(14);
        canvas.drawText("按键布局", card.left + pad2, card.top + dp(30), titlePaint);
        String note = selected == null
                ? "点按键选中；拖按键改位置，拖这个窗口可以移开它"
                : "已选中 " + selected + "：拖它或调下面两项";
        canvas.save();
        canvas.clipRect(card.left + pad2, card.top, card.right - pad2, card.bottom);
        canvas.drawText(note, card.left + pad2, card.top + dp(52), notePaint);
        canvas.restore();

        if (selected != null) {
            drawSlider(canvas, sizeSlider, "按键大小", scale, PadLayout.SCALE_MIN, PadLayout.SCALE_MAX);
            drawSlider(canvas, skinSlider, "皮肤大小", skinScale, PadLayout.SKIN_MIN, PadLayout.SKIN_MAX);
        }

        drawButton(canvas, cancelBtn, "取消", false);
        drawButton(canvas, saveBtn, "保存", true);

        if (status != null) {
            canvas.drawText(status, card.left + pad2, card.bottom + dp(18), notePaint);
        }
    }

    private void drawSlider(Canvas canvas, RectF r, String label, float value, float lo, float hi) {
        if (r.isEmpty()) return;
        canvas.drawRoundRect(r, dp(9), dp(9), sliderTrack);
        float f = (value - lo) / (hi - lo);
        f = Math.max(0f, Math.min(1f, f));
        float kx = r.left + f * r.width();
        canvas.drawRoundRect(new RectF(r.left, r.top, kx, r.bottom), dp(9), dp(9), sliderFill);
        canvas.drawCircle(kx, r.centerY(), dp(11), sliderKnob);
        canvas.drawText(label + " " + Math.round(value * 100) + "%", r.left, r.top - dp(6), notePaint);
    }

    private void drawButton(Canvas canvas, RectF r, String label, boolean primary) {
        chipPaint.setColor(primary ? 0xFF6FCF73 : 0xFF2E2E36);
        canvas.drawRoundRect(r, dp(10), dp(10), chipPaint);
        Paint tp = primary ? chipTextOn : chipText;
        float tw = tp.measureText(label);
        canvas.drawText(label, r.centerX() - tw / 2f, r.centerY() + dp(5), tp);
    }

    void setStatus(String text) {
        status = text;
        invalidate();
    }

    private void applySizeSlider(float x) {
        float f = (x - sizeSlider.left) / Math.max(1f, sizeSlider.width());
        f = Math.max(0f, Math.min(1f, f));
        scale = PadLayout.SCALE_MIN + f * (PadLayout.SCALE_MAX - PadLayout.SCALE_MIN);
        scale = Math.round(scale * 20f) / 20f;   // steps of 5 % of the default
        listener.onScale(scale);
        invalidate();
    }

    private void applySkinSlider(float x) {
        float f = (x - skinSlider.left) / Math.max(1f, skinSlider.width());
        f = Math.max(0f, Math.min(1f, f));
        skinScale = PadLayout.SKIN_MIN + f * (PadLayout.SKIN_MAX - PadLayout.SKIN_MIN);
        listener.onSkinScale(skinScale);
        invalidate();
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        int action = e.getActionMasked();
        float x = e.getX(), y = e.getY();
        if (action == MotionEvent.ACTION_DOWN) {
            draggingCard = draggingSize = draggingSkin = false;
            if (!card.contains(x, y)) {
                // outside the window: let the gamepad underneath have it (it is a sibling below this view)
                return false;
            }
            if (cancelBtn.contains(x, y)) { listener.onCancel(); return true; }
            if (saveBtn.contains(x, y)) { listener.onSave(); return true; }
            if (selected != null && !sizeSliderHit.isEmpty() && sizeSliderHit.contains(x, y)) {
                draggingSize = true;
                applySizeSlider(x);
                return true;
            }
            if (selected != null && !skinSliderHit.isEmpty() && skinSliderHit.contains(x, y)) {
                draggingSkin = true;
                applySkinSlider(x);
                return true;
            }
            draggingCard = true;
            grabX = x - card.left;
            grabY = y - card.top;
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (draggingSize) { applySizeSlider(x); return true; }
            if (draggingSkin) { applySkinSlider(x); return true; }
            if (draggingCard) {
                card.offset(x - grabX - card.left, y - grabY - card.top);
                clampCard();
                layoutCard(false);
                invalidate();
            }
            return true;
        }
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            draggingCard = draggingSize = draggingSkin = false;
            return true;
        }
        return true;
    }
}
