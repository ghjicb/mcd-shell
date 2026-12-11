package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import com.pkg_nx.android.game.Native;

final class FpsOverlay extends View {
    private static final long PERIOD_MS = 500L;
    private static final String TAG = "McdFps";
    private double fps;
    private final Handler handler;
    private long[] prev;
    private boolean running;
    private final Paint text;
    private final Runnable tick;

    /* renamed from: -$$Nest$fgethandler */
    static Handler m_$$Nest$fgethandler(FpsOverlay fpsOverlay) {
        return fpsOverlay.handler;
    }

    /* renamed from: -$$Nest$fgetrunning */
    static boolean m_$$Nest$fgetrunning(FpsOverlay fpsOverlay) {
        return fpsOverlay.running;
    }

    /* renamed from: -$$Nest$msample */
    static void m_$$Nest$msample(FpsOverlay fpsOverlay) {
        fpsOverlay.sample();
    }

    FpsOverlay(Context context) {
        super(context);
        Paint paint = new Paint(1);
        this.text = paint;
        this.handler = new Handler(Looper.getMainLooper());
        this.tick = new Runnable() {
            public void run() {
                if (!FpsOverlay.m_$$Nest$fgetrunning(FpsOverlay.this)) {
                    return;
                } else {
                    FpsOverlay.m_$$Nest$msample(FpsOverlay.this);
                    FpsOverlay.m_$$Nest$fgethandler(FpsOverlay.this).postDelayed(this, 500L);
                    return;
                }
            }
        };
        float f = getResources().getDisplayMetrics().density;
        paint.setColor(-3408);
        paint.setTextSize(15.0f * f);
        paint.setTypeface(Typeface.DEFAULT_BOLD);
        paint.setShadowLayer(3.0f * f, 0.0f, f * 1.0f, -16777216);
        setClickable(false);
        setFocusable(false);
    }

    private void sample() {
        long[] jArr;
        try {
            jArr = Native.perfSample();
        } catch (Throwable throwable) {
            String str = String.valueOf(throwable);
            Log.w("McdFps", new StringBuilder("perfSample unavailable: ").append(str).toString());
            this.running = false;
            this.fps = 0.0;
            this.prev = null;
            invalidate();
            return;
        }
        this.fps = PerfSample.fps(this.prev, jArr);
        this.prev = jArr;
        invalidate();
    }

    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.running) {
            this.handler.removeCallbacks(this.tick);
            this.handler.post(this.tick);
        }
    }

    protected void onDetachedFromWindow() {
        this.handler.removeCallbacks(this.tick);
        super.onDetachedFromWindow();
    }

    protected void onDraw(Canvas canvas) {
        if (!this.running) {
            return;
        } else {
            float f = getResources().getDisplayMetrics().density * 12.0f;
            float f2 = this.text.getTextSize() + f;
            String str = PerfSample.label(this.fps);
            canvas.drawText(str, ((float) getWidth() - f) - this.text.measureText(str), f2, this.text);
            return;
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    boolean readoutOn() {
        return this.running;
    }

    void setReadout(boolean z) {
        if (this.running == z) {
            return;
        } else {
            this.running = z;
            this.handler.removeCallbacks(this.tick);
            if (z) {
                this.prev = null;
                this.fps = 0.0;
                this.handler.post(this.tick);
            } else {
                this.prev = null;
                this.fps = 0.0;
            }
            invalidate();
            return;
        }
    }
}
