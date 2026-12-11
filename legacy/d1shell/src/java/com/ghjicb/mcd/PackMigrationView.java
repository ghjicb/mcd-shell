package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;

/**
 * The overlay shown while the first-run asset copy runs: the game has no picture yet, and without a word
 * of explanation a player would think the shell hung for several minutes.
 *
 * <p>Deliberately dumb: no timers, no animation, no touch handling. The copying thread pushes text and
 * byte counts at it through the activity's {@code runOnUiThread}.
 */
final class PackMigrationView extends View {

    private final Paint bg = new Paint();
    private final Paint titlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint bodyPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint bar = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF trackRect = new RectF();
    private final RectF barRect = new RectF();

    private String title = "正在准备游戏资产";
    private String status = "";
    private String current = "";
    private long done;
    private long total;

    PackMigrationView(Context context) {
        super(context);
        bg.setColor(Color.BLACK);
        titlePaint.setColor(Color.WHITE);
        titlePaint.setTextSize(sp(20));
        titlePaint.setFakeBoldText(true);
        bodyPaint.setColor(0xFFBFBFC6);
        bodyPaint.setTextSize(sp(13));
        track.setColor(0xFF26262C);
        bar.setColor(0xFF6FCF73);
    }

    private float sp(float v) {
        return v * getResources().getDisplayMetrics().scaledDensity;
    }

    private float dp(float v) {
        return v * getResources().getDisplayMetrics().density;
    }

    void setTitleText(String text) {
        title = text;
        invalidate();
    }

    void setStatus(String text) {
        status = text;
        invalidate();
    }

    void setProgress(long doneBytes, long totalBytes, String file) {
        done = doneBytes;
        total = totalBytes;
        current = file == null ? "" : file;
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        canvas.drawRect(0, 0, getWidth(), getHeight(), bg);
        float cx = getWidth() / 2f;
        float y = getHeight() * 0.40f;
        drawCentered(canvas, title, cx, y, titlePaint);
        y += dp(30);
        if (!status.isEmpty()) {
            float max = getWidth() * 0.88f;
            for (String line : status.split("\n")) {
                drawCentered(canvas, fit(line, bodyPaint, max), cx, y, bodyPaint);
                y += dp(22);
            }
        }
        y += dp(46);
        float w = Math.min(getWidth() * 0.62f, dp(520));
        trackRect.set(cx - w / 2f, y, cx + w / 2f, y + dp(10));
        canvas.drawRoundRect(trackRect, dp(5), dp(5), track);
        int percent = total <= 0 ? 0 : (int) (done * 100L / total);
        barRect.set(trackRect);
        barRect.right = trackRect.left + trackRect.width() * (percent / 100f);
        if (barRect.width() > 0) {
            canvas.drawRoundRect(barRect, dp(5), dp(5), bar);
        }
        y += dp(34);
        String line = percent + "%　" + gb(done) + " / " + gb(total);
        drawCentered(canvas, line, cx, y, bodyPaint);
        if (!current.isEmpty()) {
            y += dp(26);
            drawCentered(canvas, fit(current, bodyPaint, getWidth() * 0.8f), cx, y, bodyPaint);
        }
    }

    /** Keeps a long line on screen by dropping its head; the tail is what identifies the file. */
    private static String fit(String text, Paint p, float max) {
        if (p.measureText(text) <= max) {
            return text;
        }
        String name = text;
        while (name.length() > 4 && p.measureText("…" + name) > max) {
            name = name.substring(1);
        }
        return "…" + name;
    }

    private void drawCentered(Canvas canvas, String text, float cx, float y, Paint p) {
        canvas.drawText(text, cx - p.measureText(text) / 2f, y, p);
    }

    private static String gb(long bytes) {
        if (bytes >= 1073741824L) {
            return String.format(java.util.Locale.US, "%.1f GB", bytes / 1073741824.0);
        }
        return String.format(java.util.Locale.US, "%.0f MB", bytes / 1048576.0);
    }
}
