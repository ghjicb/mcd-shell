package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import java.util.Locale;

final class PackMigrationView extends View {
    private final Paint bar;
    private final RectF barRect;
    private final Paint paint_bg; // renamed from: bg
    private final Paint bodyPaint;
    private String current;
    private long done;
    private String status;
    private String title;
    private final Paint titlePaint;
    private long total;
    private final Paint track;
    private final RectF trackRect;

    PackMigrationView(Context context) {
        String str;
        super(context);
        Paint paint = new Paint();
        this.paint_bg = paint;
        Paint paint2 = new Paint(1);
        this.titlePaint = paint2;
        Paint paint3 = new Paint(1);
        this.bodyPaint = paint3;
        Paint paint4 = new Paint(1);
        this.track = paint4;
        Paint paint5 = new Paint(1);
        this.bar = paint5;
        this.trackRect = new RectF();
        this.barRect = new RectF();
        if (I18n.sChinese) {
            str = "\u6b63\u5728\u51c6\u5907\u6e38\u620f\u8d44\u4ea7";
        } else {
            str = "Preparing game assets";
        }
        this.title = str;
        this.status = "";
        this.current = "";
        paint.setColor(-16777216);
        paint2.setColor(-1);
        paint2.setTextSize(msp(20.0f));
        paint2.setFakeBoldText(true);
        paint3.setColor(-4210746);
        paint3.setTextSize(msp(13.0f));
        paint4.setColor(-14277076);
        paint5.setColor(-9449613);
    }

    /* renamed from: dp */
    private float mdp(float f) {
        return f * getResources().getDisplayMetrics().density;
    }

    private void drawCentered(Canvas canvas, String str, float f, float f2, Paint paint) {
        canvas.drawText(str, f - (paint.measureText(str) / 2.0f), f2, paint);
    }

    private static String fit(String str, Paint paint, float f) {
        if (paint.measureText(str) <= f) {
            return str;
        } else {
            while (true) {
                int i = str.length();
                if (i > 4 && paint.measureText(new StringBuilder("\u2026").append(str).toString()) > f) {
                    str = str.substring(1);
                    continue;
                }
                break;
            }
            return new StringBuilder("\u2026").append(str).toString();
        }
    }

    /* renamed from: gb */
    private static String mgb(long j) {
        if (j >= 1073741824L) {
            return String.format(Locale.locale_US, "%.1f GB", new Object[]{Double.valueOf((double) j / 1073741824.0)});
        } else {
            return String.format(Locale.locale_US, "%.0f MB", new Object[]{Double.valueOf((double) j / 1048576.0)});
        }
    }

    /* renamed from: sp */
    private float msp(float f) {
        return f * getResources().getDisplayMetrics().scaledDensity;
    }

    protected void onDraw(Canvas canvas) {
        float f7;
        int i5;
        int i7;
        float f = (float) getWidth();
        float f2 = (float) getHeight();
        Paint paint = this.paint_bg;
        Canvas canvas2 = canvas;
        canvas2.drawRect(0.0f, 0.0f, f, f2, paint);
        Canvas canvas3 = canvas2;
        float f3 = (float) getWidth();
        float f4 = f3 / 2.0f;
        float f5 = (float) getHeight() * 0.4000000059604645f;
        String str = this.title;
        Paint paint2 = this.titlePaint;
        PackMigrationView packMigrationView = this;
        packMigrationView.drawCentered(canvas3, str, f4, f5, paint2);
        f7 = f5 + packMigrationView.mdp(30.0f);
        boolean z = packMigrationView.status.isEmpty();
        i7 = 0;
        if (!z) {
            float f6 = (float) packMigrationView.getWidth() * 0.8799999952316284f;
            String[] strArr = packMigrationView.status.split("\n");
            int i4 = strArr.length;
            i5 = i7;
            while (i5 < i4) {
                packMigrationView.drawCentered(canvas3, fit(strArr[i5], packMigrationView.bodyPaint, f6), f4, f7, packMigrationView.bodyPaint);
                f7 += packMigrationView.mdp(22.0f);
                i5++;
            }
        }
        float f8 = f7 + packMigrationView.mdp(46.0f);
        float f9 = Math.min((float) packMigrationView.getWidth() * 0.6200000047683716f, packMigrationView.mdp(520.0f));
        RectF rectF = packMigrationView.trackRect;
        float f10 = f9 / 2.0f;
        rectF.set(f4 - f10, f8, f10 + f4, packMigrationView.mdp(10.0f) + f8);
        RectF rectF2 = packMigrationView.trackRect;
        canvas3.drawRoundRect(rectF2, packMigrationView.mdp(5.0f), packMigrationView.mdp(5.0f), packMigrationView.track);
        long j = packMigrationView.total;
        if (j > 0L) {
            i7 = (int) ((packMigrationView.done * 100L) / j);
        }
        packMigrationView.barRect.set(packMigrationView.trackRect);
        packMigrationView.barRect.right = packMigrationView.trackRect.left + (packMigrationView.trackRect.width() * ((float) i7 / 100.0f));
        if (packMigrationView.barRect.width() > 0) {
            canvas3.drawRoundRect(packMigrationView.barRect, packMigrationView.mdp(5.0f), packMigrationView.mdp(5.0f), packMigrationView.bar);
        }
        float f11 = f8 + packMigrationView.mdp(34.0f);
        String str2 = mgb(packMigrationView.done);
        String str3 = mgb(packMigrationView.total);
        packMigrationView.drawCentered(canvas3, new StringBuilder().append(i7).append("%\u3000").append(str2).append(" / ").append(str3).toString(), f4, f11, packMigrationView.bodyPaint);
        if (!packMigrationView.current.isEmpty()) {
            float f12 = packMigrationView.mdp(26.0f);
            packMigrationView.drawCentered(canvas3, fit(packMigrationView.current, packMigrationView.bodyPaint, (float) packMigrationView.getWidth() * 0.800000011920929f), f4, f11 + f12, packMigrationView.bodyPaint);
        }
    }

    void setProgress(long j, long j2, String str) {
        this.done = j;
        this.total = j2;
        if (str == null) {
            str = "";
        }
        this.current = str;
        invalidate();
    }

    void setStatus(String str) {
        this.status = str;
        invalidate();
    }

    void setTitleText(String str) {
        this.title = str;
        invalidate();
    }
}
