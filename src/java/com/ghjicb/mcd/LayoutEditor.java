package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Paint.Style;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Toast;

final class LayoutEditor extends View {
    private final Paint borderPaint;
    private final RectF cancelBtn;
    private final RectF card;
    private final Paint cardPaint;
    private final Paint chipPaint;
    private final Paint chipText;
    private final Paint chipTextOn;
    private boolean draggingCard;
    private boolean draggingSize;
    private boolean draggingSkin;
    private float grabX;
    private float grabY;
    private int h;
    private final RectF hideBtn;
    private final Listener listener;
    private final Paint notePaint;
    private final PadOverlay pad;
    private final RectF resetBtn;
    private final RectF saveBtn;
    private float scale;
    private String selected;
    private final RectF sizeSlider;
    private final RectF sizeSliderHit;
    private float skinScale;
    private final RectF skinSlider;
    private final RectF skinSliderHit;
    private final Paint sliderFill;
    private final Paint sliderKnob;
    private final Paint sliderTrack;
    private String status;
    private final Paint titlePaint;
    private int w;

    static interface Listener {

        public abstract void onCancel();

        public abstract void onSave();

        public abstract void onScale(float f);

        public abstract void onSkinScale(float f);
    }

    LayoutEditor(Context context, PadOverlay padOverlay, Listener listener) {
        super(context);
        this.hideBtn = new RectF();
        this.resetBtn = new RectF();
        Paint paint = new Paint(1);
        this.cardPaint = paint;
        Paint paint2 = new Paint(1);
        this.borderPaint = paint2;
        Paint paint3 = new Paint(1);
        this.titlePaint = paint3;
        Paint paint4 = new Paint(1);
        this.notePaint = paint4;
        Paint paint5 = new Paint(1);
        this.chipPaint = paint5;
        Paint paint6 = new Paint(1);
        this.chipText = paint6;
        Paint paint7 = new Paint(1);
        this.chipTextOn = paint7;
        Paint paint8 = new Paint(1);
        this.sliderTrack = paint8;
        Paint paint9 = new Paint(1);
        this.sliderFill = paint9;
        Paint paint10 = new Paint(1);
        this.sliderKnob = paint10;
        this.card = new RectF();
        this.saveBtn = new RectF();
        this.cancelBtn = new RectF();
        this.sizeSlider = new RectF();
        this.sizeSliderHit = new RectF();
        this.skinSlider = new RectF();
        this.skinSliderHit = new RectF();
        this.scale = 1.0f;
        this.skinScale = 1.0f;
        this.pad = padOverlay;
        this.listener = listener;
        setClickable(true);
        float f = getResources().getDisplayMetrics().density;
        paint.setColor(-266856420);
        paint2.setColor(-12829626);
        paint2.setStyle(Style.STROKE);
        paint2.setStrokeWidth(1.5f * f);
        paint3.setColor(-855307);
        paint3.setTextSize(17.0f * f);
        paint3.setTypeface(Typeface.DEFAULT_BOLD);
        paint4.setColor(-5658189);
        paint4.setTextSize(12.0f * f);
        paint4.setAntiAlias(true);
        paint5.setStyle(Style.FILL);
        float f2 = f * 14.0f;
        paint6.setTextSize(f2);
        paint6.setColor(-1644822);
        paint6.setAntiAlias(true);
        paint7.setTextSize(f2);
        paint7.setColor(-15719409);
        paint7.setTypeface(Typeface.DEFAULT_BOLD);
        paint7.setAntiAlias(true);
        paint8.setColor(-13355972);
        paint9.setColor(-9449613);
        paint10.setColor(-855307);
    }

    private void applySizeSlider(float f) {
        float f2 = f - this.sizeSlider.left;
        float f3 = this.sizeSlider.width();
        float f4 = (Math.max(0.0f, Math.min(1.0f, f2 / Math.max(1.0f, f3))) * 2.5f) + 0.5f;
        this.scale = f4;
        float f5 = (float) Math.round(f4 * 20.0f) / 20.0f;
        this.scale = f5;
        this.listener.onScale(f5);
        invalidate();
    }

    private void applySkinSlider(float f) {
        float f2 = f - this.skinSlider.left;
        float f3 = this.skinSlider.width();
        float f4 = (Math.max(0.0f, Math.min(1.0f, f2 / Math.max(1.0f, f3))) * 2.9000000953674316f) + 0.10000000149011612f;
        this.skinScale = f4;
        this.listener.onSkinScale(f4);
        invalidate();
    }

    private float cardHeight() {
        float f3;
        float f = mdp(38.0f);
        float f2 = f + mdp(20.0f);
        f3 = f2 + mdp(12.0f);
        if (this.selected != null) {
            f3 += (((mdp(20.0f) + mdp(14.0f)) + mdp(16.0f)) + mdp(12.0f)) * 2.0f;
        }
        return f3 + ((mdp(8.0f) + mdp(36.0f)) + mdp(10.0f));
    }

    private void clampCard() {
        float f = this.card.left;
        if (f < 0) {
            RectF rectF = this.card;
            rectF.offset(-rectF.left, 0.0f);
        }
        if (this.card.top < 0) {
            RectF rectF2 = this.card;
            rectF2.offset(0.0f, -rectF2.top);
        }
        float f2 = this.card.right;
        int i2 = this.w;
        if (f2 > (float) i2) {
            RectF rectF3 = this.card;
            rectF3.offset((float) i2 - rectF3.right, 0.0f);
        }
        float f3 = this.card.bottom;
        int i3 = this.h;
        if (f3 > (float) i3) {
            RectF rectF4 = this.card;
            rectF4.offset(0.0f, (float) i3 - rectF4.bottom);
        }
    }

    /* renamed from: dp */
    private float mdp(float f) {
        return f * getResources().getDisplayMetrics().density;
    }

    private void drawButton(Canvas canvas, RectF rectF, String str, boolean z) {
        int i;
        Paint paint2;
        Paint paint = this.chipPaint;
        if (z) {
            i = -9449613;
        } else {
            i = -13750730;
        }
        paint.setColor(i);
        canvas.drawRoundRect(rectF, mdp(10.0f), mdp(10.0f), this.chipPaint);
        if (z) {
            paint2 = this.chipTextOn;
        } else {
            paint2 = this.chipText;
        }
        float f = paint2.measureText(str);
        canvas.drawText(str, rectF.centerX() - (f / 2.0f), rectF.centerY() + mdp(5.0f), paint2);
    }

    private void drawSlider(Canvas canvas, RectF rectF, String str, float f, float f2, float f3) {
        if (rectF.isEmpty()) {
            return;
        } else {
            canvas.drawRoundRect(rectF, mdp(9.0f), mdp(9.0f), this.sliderTrack);
            float f4 = Math.max(0.0f, Math.min(1.0f, (f - f2) / (f3 - f2)));
            float f5 = rectF.left + (f4 * rectF.width());
            canvas.drawRoundRect(new RectF(rectF.left, rectF.top, f5, rectF.bottom), mdp(9.0f), mdp(9.0f), this.sliderFill);
            canvas.drawCircle(f5, rectF.centerY(), mdp(11.0f), this.sliderKnob);
            int i2 = Math.round(f * 100.0f);
            canvas.drawText(new StringBuilder().append(str).append(" ").append(i2).append("%").toString(), rectF.left, rectF.top - mdp(6.0f), this.notePaint);
            return;
        }
    }

    private void layoutCard(boolean z) {
        int i = this.w;
        if (i == 0) {
            return;
        } else {
            float f = Math.min((float) i * 0.4000000059604645f, mdp(440.0f));
            float f2 = cardHeight();
            if (z) {
                float f3 = ((float) this.w - mdp(8.0f)) - f;
                float f4 = ((float) this.h - mdp(8.0f)) - f2;
                this.card.set(f3, f4, f + f3, f2 + f4);
            } else {
                RectF rectF = this.card;
                rectF.set(rectF.left, this.card.top, this.card.left + f, this.card.top + f2);
                clampCard();
            }
            float f5 = mdp(14.0f);
            String str = this.selected;
            if (str != null) {
                float f6 = this.card.top + mdp(38.0f);
                float f7 = f6 + mdp(20.0f);
                float f8 = (f7 + mdp(12.0f)) + mdp(6.0f);
                this.sizeSlider.set(this.card.left + f5, f8, this.card.right - f5, mdp(14.0f) + f8);
                RectF rectF2 = this.sizeSliderHit;
                float f9 = this.sizeSlider.left - mdp(12.0f);
                float f10 = this.sizeSlider.top;
                rectF2.set(f9, f10 - mdp(16.0f), this.sizeSlider.right + mdp(12.0f), this.sizeSlider.bottom + mdp(16.0f));
                float f11 = f8 + (((mdp(20.0f) + mdp(14.0f)) + mdp(16.0f)) + mdp(2.0f));
                this.skinSlider.set(this.card.left + f5, f11, this.card.right - f5, mdp(14.0f) + f11);
                this.skinSliderHit.set(this.skinSlider.left - mdp(12.0f), this.skinSlider.top - mdp(16.0f), this.skinSlider.right + mdp(12.0f), this.skinSlider.bottom + mdp(16.0f));
            } else {
                this.sizeSlider.setEmpty();
                this.sizeSliderHit.setEmpty();
                this.skinSlider.setEmpty();
                this.skinSliderHit.setEmpty();
            }
            float f12 = (this.card.width() - (3.0f * f5)) / 2.0f;
            float f13 = this.card.bottom - mdp(8.0f);
            float f14 = f13 - mdp(36.0f);
            this.cancelBtn.set(this.card.left + f5, f14, (this.card.left + f5) + f12, mdp(36.0f) + f14);
            this.saveBtn.set((this.card.right - f5) - f12, f14, this.card.right - f5, mdp(36.0f) + f14);
            return;
        }
    }

    private void layoutExtraButtons() {
        RectF rectF = this.card;
        float f = rectF.left;
        float f2 = rectF.right;
        float f3 = rectF.bottom;
        float f4 = (f2 - f) / 2.0f;
        float f5 = mdp(8.0f);
        float f6 = mdp(36.0f);
        float f7 = (((f3 - f5) - f6) - mdp(10.0f)) - f6;
        float f8 = f + f5;
        float f9 = f8 + f4;
        float f10 = f2 - f5;
        float f11 = f7 + f6;
        this.hideBtn.set(f8, f7, f9, f11);
        this.resetBtn.set(f9, f7, f10, f11);
    }

    private void onHideClicked() {
        String str2;
        String str3;
        String str = this.selected;
        if (str == null) {
            if (I18n.sChinese) {
                str2 = "\u5148\u70b9\u4e00\u4e2a\u6309\u952e\u9009\u4e2d\uff0c\u518d\u70b9\u9690\u85cf";
            } else {
                str2 = "Tap a key first, then hide it";
            }
            setStatus(str2);
            Toast.makeText(getContext(), str2, 0).show();
            invalidate();
            return;
        } else {
            PadHider padHider = new PadHider(getContext());
            if (!padHider.toggle(str)) {
                if (I18n.sChinese) {
                    str3 = "\u5df2\u53d6\u6d88\u9690\u85cf\uff1a";
                } else {
                    str3 = "Shown again: ";
                }
            } else {
                PadOverlay padOverlay = this.pad;
                if (padOverlay != null) {
                    padOverlay.clearSelection();
                }
                if (I18n.sChinese) {
                    str3 = "\u5df2\u9690\u85cf\uff1a";
                } else {
                    str3 = "Hidden: ";
                }
            }
            String str4 = new StringBuilder(str3).append(str).toString();
            setStatus(str4);
            padHider.apply(this.pad);
            ((GameActivity) getContext()).syncPadHidden();
            invalidate();
            Toast.makeText(getContext(), str4, 0).show();
            return;
        }
    }

    private void onResetClicked() {
        String str;
        Context context = getContext();
        PadHider padHider = new PadHider(context);
        padHider.clear();
        PadOverlay padOverlay = this.pad;
        padHider.apply(padOverlay);
        if (padOverlay != null) {
            padOverlay.setLayout(PadHider.defaultLayout(context));
        }
        if (I18n.sChinese) {
            str = "\u5df2\u6062\u590d\u9ed8\u8ba4\u5e03\u5c40\uff0c\u9690\u85cf\u7684\u6309\u952e\u4e5f\u56de\u6765\u4e86";
        } else {
            str = "Default layout restored; hidden keys are back";
        }
        setStatus(str);
        invalidate();
    }

    void close() {
        setVisibility(8);
    }

    protected void onDraw(Canvas canvas) {
        String str;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        if (this.w != 0) {
            float f = mdp(14.0f);
            canvas.drawRoundRect(this.card, f, f, this.cardPaint);
            canvas.drawRoundRect(this.card, f, f, this.borderPaint);
            float f2 = mdp(14.0f);
            float f3 = this.card.left + f2;
            float f4 = this.card.top + mdp(30.0f);
            Paint paint = this.titlePaint;
            if (I18n.sChinese) {
                str = "\u6309\u952e\u5e03\u5c40";
            } else {
                str = "Key layout";
            }
            canvas.drawText(str, f3, f4, paint);
            String str2 = this.selected;
            if (str2 == null) {
                if (I18n.sChinese) {
                    str5 = "\u70b9\u6309\u952e\u9009\u4e2d\uff1b\u62d6\u6309\u952e\u6539\u4f4d\u7f6e\uff0c\u62d6\u8fd9\u4e2a\u7a97\u53e3\u53ef\u4ee5\u79fb\u5f00\u5b83";
                } else {
                    str5 = "Tap a key to select it; drag a key to move it, drag this window to move it aside";
                }
            } else {
                if (I18n.sChinese) {
                    str3 = "\u5df2\u9009\u4e2d ";
                } else {
                    str3 = "Selected ";
                }
                StringBuilder stringBuilder = new StringBuilder(str3);
                StringBuilder stringBuilder2 = stringBuilder.append(str2);
                if (I18n.sChinese) {
                    str4 = "\uff1a\u62d6\u5b83\u6216\u8c03\u4e0b\u9762\u4e24\u9879";
                } else {
                    str4 = ": drag it or adjust the two items below";
                }
                str5 = stringBuilder2.append(str4).toString();
            }
            canvas.save();
            canvas.clipRect(this.card.left + f2, this.card.top, this.card.right - f2, this.card.bottom);
            canvas.drawText(str5, this.card.left + f2, this.card.top + mdp(52.0f), this.notePaint);
            canvas.restore();
            if (this.selected != null) {
                RectF rectF = this.sizeSlider;
                float f5 = this.scale;
                if (I18n.sChinese) {
                    str6 = "\u6309\u952e\u5927\u5c0f";
                } else {
                    str6 = "Key size";
                }
                LayoutEditor layoutEditor = this;
                Canvas canvas2 = canvas;
                layoutEditor.drawSlider(canvas2, rectF, str6, f5, 0.5f, 3.0f);
                RectF rectF2 = this.skinSlider;
                float f6 = this.skinScale;
                if (I18n.sChinese) {
                    str7 = "\u76ae\u80a4\u5927\u5c0f";
                } else {
                    str7 = "Skin size";
                }
                layoutEditor.drawSlider(canvas2, rectF2, str7, f6, 0.10000000149011612f, 3.0f);
            }
            layoutExtraButtons();
            RectF rectF3 = this.hideBtn;
            if (I18n.sChinese) {
                str8 = "\u9690\u85cf";
            } else {
                str8 = "Hide";
            }
            drawButton(canvas, rectF3, str8, false);
            RectF rectF4 = this.resetBtn;
            if (I18n.sChinese) {
                str9 = "\u6062\u590d";
            } else {
                str9 = "Reset";
            }
            drawButton(canvas, rectF4, str9, false);
            RectF rectF5 = this.cancelBtn;
            if (I18n.sChinese) {
                str10 = "\u53d6\u6d88";
            } else {
                str10 = "Cancel";
            }
            drawButton(canvas, rectF5, str10, false);
            RectF rectF6 = this.saveBtn;
            if (I18n.sChinese) {
                str11 = "\u4fdd\u5b58";
            } else {
                str11 = "Save";
            }
            drawButton(canvas, rectF6, str11, true);
            String str12 = this.status;
            if (str12 != null) {
                canvas.drawText(str12, this.card.left + f2, this.card.bottom + mdp(18.0f), this.notePaint);
            }
        }
    }

    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.w = i;
        this.h = i2;
        if (getVisibility() == 0) {
            layoutCard(true);
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        int i = motionEvent.getActionMasked();
        float f = motionEvent.getX();
        float f2 = motionEvent.getY();
        if (i == 0) {
            this.draggingSkin = false;
            this.draggingSize = false;
            this.draggingCard = false;
            if (!this.card.contains(f, f2)) {
                return false;
            } else {
                layoutExtraButtons();
                if (this.hideBtn.contains(f, f2)) {
                    onHideClicked();
                    return true;
                } else {
                    if (this.resetBtn.contains(f, f2)) {
                        onResetClicked();
                        return true;
                    } else {
                        if (this.cancelBtn.contains(f, f2)) {
                            this.listener.onCancel();
                            return true;
                        } else {
                            if (this.saveBtn.contains(f, f2)) {
                                this.listener.onSave();
                                return true;
                            } else {
                                if (this.selected != null && !this.sizeSliderHit.isEmpty() && this.sizeSliderHit.contains(f, f2)) {
                                    this.draggingSize = true;
                                    applySizeSlider(f);
                                    return true;
                                } else {
                                    if (this.selected != null && !this.skinSliderHit.isEmpty() && this.skinSliderHit.contains(f, f2)) {
                                        this.draggingSkin = true;
                                        applySkinSlider(f);
                                        return true;
                                    } else {
                                        this.draggingCard = true;
                                        this.grabX = f - this.card.left;
                                        this.grabY = f2 - this.card.top;
                                        return true;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (i == 2) {
                if (this.draggingSize) {
                    applySizeSlider(f);
                    return true;
                } else {
                    if (this.draggingSkin) {
                        applySkinSlider(f);
                        return true;
                    } else {
                        if (this.draggingCard) {
                            RectF rectF = this.card;
                            rectF.offset((f - this.grabX) - rectF.left, (f2 - this.grabY) - this.card.top);
                            clampCard();
                            layoutCard(false);
                            invalidate();
                        }
                        return true;
                    }
                }
            } else {
                if (i != 1 && i != 3) {
                    return true;
                } else {
                    this.draggingSkin = false;
                    this.draggingSize = false;
                    this.draggingCard = false;
                    return true;
                }
            }
        }
    }

    void open() {
        this.draggingSkin = false;
        this.draggingSize = false;
        this.draggingCard = false;
        this.grabY = 0.0f;
        this.grabX = 0.0f;
        this.selected = null;
        this.scale = 1.0f;
        this.skinScale = 1.0f;
        this.status = null;
        setVisibility(0);
        layoutCard(true);
        invalidate();
    }

    String selectedName() {
        return this.selected;
    }

    void setSelected(String str) {
        float f;
        float f2;
        this.selected = str;
        PadOverlay padOverlay = this.pad;
        f2 = 1.0f;
        if (padOverlay != null && str != null) {
            f = padOverlay.scaleOf(str);
        } else {
            f = f2;
        }
        this.scale = f;
        PadOverlay padOverlay2 = this.pad;
        if (padOverlay2 != null && str != null) {
            f2 = padOverlay2.skinScaleOf(str);
        }
        this.skinScale = f2;
        layoutCard(false);
        invalidate();
    }

    void setStatus(String str) {
        this.status = str;
        invalidate();
    }
}
