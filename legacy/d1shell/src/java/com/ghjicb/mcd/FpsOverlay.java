package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;

/**
 * The frame-rate readout the 「操控」section's 显示 FPS switch turns on: a small number in the top-right
 * corner, refreshed twice a second from {@code Native.perfSample()} (see {@link PerfSample}).
 *
 * <p>It must never eat a touch: the view is a sibling of the gamepad under the same FrameLayout and its
 * {@code onTouchEvent} returns false for everything, so the gamepad and the game's own touch screen keep
 * receiving what they did before. Drawing only, no clicks.
 */
final class FpsOverlay extends View {

    private static final String TAG = "McdFps";
    private static final long PERIOD_MS = 500;

    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Handler handler = new Handler(Looper.getMainLooper());
    private long[] prev;
    private double fps;
    private boolean running;

    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            if (!running) return;
            sample();
            handler.postDelayed(this, PERIOD_MS);
        }
    };

    FpsOverlay(Context c) {
        super(c);
        float d = getResources().getDisplayMetrics().density;
        text.setColor(0xFFFFF2B0);
        text.setTextSize(15f * d);
        text.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        text.setShadowLayer(3f * d, 0f, 1f * d, 0xFF000000);
        setClickable(false);
        setFocusable(false);
    }

    /** The switch: on starts the two-a-second reads, off clears the number and stops them. */
    void setReadout(boolean on) {
        if (running == on) return;
        running = on;
        handler.removeCallbacks(tick);
        if (on) {
            prev = null;
            fps = 0;
            handler.post(tick);
        } else {
            prev = null;
            fps = 0;
        }
        invalidate();
    }

    boolean readoutOn() {
        return running;
    }

    private void sample() {
        long[] now;
        try {
            now = com.nx.android.game.Native.perfSample();
        } catch (Throwable t) {
            // an older host without the export: the readout says "-- fps" and stops asking
            Log.w(TAG, "perfSample unavailable: " + t);
            running = false;
            fps = 0;
            prev = null;
            invalidate();
            return;
        }
        fps = PerfSample.fps(prev, now);
        prev = now;
        invalidate();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (running) {
            handler.removeCallbacks(tick);
            handler.post(tick);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        handler.removeCallbacks(tick);
        super.onDetachedFromWindow();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (!running) return;
        float d = getResources().getDisplayMetrics().density;
        float pad = 12f * d;
        float y = pad + text.getTextSize();
        String label = PerfSample.label(fps);
        float x = getWidth() - pad - text.measureText(label);
        canvas.drawText(label, x, y, text);
    }

    /** Never touches: everything goes through to the gamepad and the game underneath. */
    @Override
    public boolean onTouchEvent(MotionEvent e) {
        return false;
    }
}
