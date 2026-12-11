package com.ghjicb.mcd;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Paint.Style;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import com.pkg_nx.android.game.Native;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

final class PadOverlay extends View {
    static final long BTN_A = 1L;
    static final long BTN_B = 2L;
    private static final long BTN_DOWN = 32768L;
    private static final long BTN_L = 64L;
    private static final long BTN_LEFT = 4096L;
    private static final long BTN_LS = 16L;
    private static final long BTN_MINUS = 2048L;
    private static final long BTN_PLUS = 1024L;
    private static final long BTN_R = 128L;
    private static final long BTN_RIGHT = 16384L;
    private static final long BTN_RS = 32L;
    private static final long BTN_UP = 8192L;
    static final long BTN_X = 4L;
    static final long BTN_Y = 8L;
    private static final long BTN_ZL = 256L;
    private static final long BTN_ZR = 512L;
    private static final Object[][] CTLS = null;
    static final String[] GAME_CONTROLS = null;
    static final int KIND_BUTTON = 0;
    static final int KIND_DPAD = 2;
    static final int KIND_STICK = 1;
    private static final int STICK_MAX = 32767;
    private static final String TAG = "McdPad";
    private static final long TAP_HOLD_MS = 150L;
    private boolean bootCover;
    private final Paint boxPaint;
    private Callbacks callbacks;
    private final float[] controllerDx;
    private final float[] controllerDy;
    private long controllerHat;
    private long controllerHeld;
    private final List controls;
    private int dragPtr;
    private final RectF editBox;
    private boolean editMode;
    private float grabDx;
    private float grabDy;
    private int h;
    private long held;
    private final Set hidden;
    private Bitmap knob;
    private PadLayout layout;
    private final Paint namePaint;
    private Runnable onSettings;
    private int padAlpha;
    private final Paint paint;
    private final Paint ringPaint;
    private String selected;
    private float sfX;
    private float sfY;
    private String skinDir;
    private final float[] stickDx;
    private final float[] stickDy;
    private boolean stickFloat;
    private final int[] stickPtr;
    private final List touches;
    private boolean traceLog;
    private int w;

    static interface Callbacks {

        public abstract void onControlDown(String str, int i);

        public abstract void onSelect(String str, int i);
    }

    public final class AnonymousClass0 implements Runnable {
        public final PadOverlay f$0;
        public final long f$1;

        public AnonymousClass0(PadOverlay padOverlay, long j) {
            super();
            this.f$0 = padOverlay;
            this.f$1 = j;
        }

        public final void run() {
            this.f$0.mlambda$tapPress$0$com_ghjicb_mcd_PadOverlay(this.f$1);
        }
    }

    private static final class Ctl {
        final long bit;
        final float defFx;
        final float defFy;
        final float defScale;
        float f_fx; // renamed from: fx
        float f_fy; // renamed from: fy
        final int kind;
        final String name;
        Bitmap pic;
        final String png;
        float scale;
        float skinScale;

        Ctl(String str, long j, float f, float f2, int i, Bitmap bitmap, float f3, String str2) {
            super();
            this.skinScale = 1.0f;
            this.name = str;
            this.bit = j;
            this.defFx = f;
            this.defFy = f2;
            this.f_fx = f;
            this.f_fy = f2;
            this.kind = i;
            this.png = str2;
            this.pic = bitmap;
            this.defScale = f3;
            this.scale = f3;
        }
    }

    static {
        Object[][] objArrArr = new Object[13][];
        Long longVal = Long.valueOf(1024L);
        Float floatVal = Float.valueOf(0.10000000149011612f);
        Integer integer = Integer.valueOf(0);
        Float floatVal2 = Float.valueOf(1.25f);
        Float floatVal3 = floatVal;
        Integer integer2 = integer;
        Float floatVal4 = floatVal2;
        objArrArr[0] = new Object[]{"settings", longVal, floatVal, floatVal3, integer2, "btn_settings.png", floatVal4};
        Object[] objArr = new Object[]{"plus", longVal, Float.valueOf(0.5f), floatVal3, integer2, "btn_plus.png", floatVal4};
        objArrArr[1] = objArr;
        Long longVal2 = Long.valueOf(8192L);
        Float floatVal5 = Float.valueOf(0.1720000058412552f);
        Object[] objArr2 = new Object[]{"up", longVal2, floatVal5, Float.valueOf(0.15600000321865082f), integer, "btn_up.png", floatVal2};
        objArrArr[2] = objArr2;
        Object[] objArr3 = new Object[]{"down", Long.valueOf(32768L), floatVal5, Float.valueOf(0.7170000076293945f), integer, "btn_down.png", floatVal2};
        objArrArr[3] = objArr3;
        Object[] objArr4 = new Object[]{"stick_l", Long.valueOf(0L), Float.valueOf(0.17599999904632568f), Float.valueOf(0.4059999883174896f), Integer.valueOf(1), "stick_ring.png", Float.valueOf(0.75f)};
        objArrArr[4] = objArr4;
        Object[] objArr5 = new Object[]{"zr", Long.valueOf(512L), Float.valueOf(0.7229999899864197f), Float.valueOf(0.22499999403953552f), integer, "btn_ZR.png", floatVal2};
        objArrArr[5] = objArr5;
        Object[] objArr6 = new Object[]{"b", Long.valueOf(2L), Float.valueOf(0.6019999980926514f), Float.valueOf(0.1809999942779541f), integer, "btn_B.png", floatVal2};
        objArrArr[6] = objArr6;
        Long longVal3 = Long.valueOf(8L);
        Float floatVal6 = Float.valueOf(0.546999990940094f);
        Object[] objArr7 = new Object[]{"y", longVal3, floatVal6, Float.valueOf(0.3199999928474426f), integer, "btn_Y.png", floatVal2};
        Float floatVal7 = floatVal6;
        Float floatVal8 = floatVal2;
        objArrArr[7] = objArr7;
        Object[] objArr8 = new Object[]{"a", Long.valueOf(1L), Float.valueOf(0.6449999809265137f), Float.valueOf(0.4490000009536743f), integer, "btn_A.png", Float.valueOf(2.5f)};
        objArrArr[8] = objArr8;
        Long longVal4 = Long.valueOf(4L);
        Float floatVal9 = Float.valueOf(0.5360000133514404f);
        Float floatVal10 = floatVal8;
        Object[] objArr9 = new Object[]{"x", longVal4, floatVal7, floatVal9, integer, "btn_X.png", floatVal10};
        objArrArr[9] = objArr9;
        Object[] objArr10 = new Object[]{"r", Long.valueOf(128L), Float.valueOf(0.7540000081062317f), floatVal9, integer, "btn_R.png", floatVal10};
        objArrArr[10] = objArr10;
        Long longVal5 = Long.valueOf(64L);
        Float floatVal11 = Float.valueOf(0.6639999747276306f);
        Float floatVal12 = Float.valueOf(0.7350000143051147f);
        int i17 = 10;
        objArrArr[11] = new Object[]{"l", longVal5, floatVal11, floatVal12, integer, "btn_L.png", floatVal10};
        objArrArr[12] = new Object[]{"left", Long.valueOf(4096L), Float.valueOf(0.8700000047683716f), Float.valueOf(0.6200000047683716f), Integer.valueOf(0), "btn_left.png", Float.valueOf(1.0f)};
        CTLS = objArrArr;
        String[] strArr = new String[i17];
        strArr[0] = "up";
        strArr[1] = "down";
        strArr[2] = "stick_l";
        strArr[3] = "zr";
        strArr[4] = "b";
        strArr[5] = "y";
        strArr[6] = "a";
        strArr[7] = "x";
        strArr[8] = "r";
        strArr[9] = "l";
        GAME_CONTROLS = strArr;
    }

    /* WARNING: 3 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    PadOverlay(Context context) {
        InputStream inputStream;
        String str2;
        Bitmap bitmap;
        int i7;
        PadOverlay padOverlay = this;
        super(context);
        padOverlay.controls = new ArrayList();
        padOverlay.paint = new Paint(3);
        padOverlay.ringPaint = new Paint(1);
        padOverlay.namePaint = new Paint(1);
        padOverlay.padAlpha = 153;
        padOverlay.stickPtr = new int[]{-1, -1};
        padOverlay.stickDx = new float[]{0.0f, 0.0f};
        padOverlay.stickDy = new float[]{0.0f, 0.0f};
        padOverlay.controllerDx = new float[]{0.0f, 0.0f};
        padOverlay.controllerDy = new float[]{0.0f, 0.0f};
        padOverlay.touches = new ArrayList();
        padOverlay.layout = PadLayout.empty();
        padOverlay.hidden = new HashSet();
        padOverlay.editBox = new RectF();
        padOverlay.boxPaint = new Paint(1);
        padOverlay.dragPtr = -1;
        padOverlay.skinDir = "skin";
        padOverlay.traceLog = true;
        Object[][] objArrArr = CTLS;
        int i5 = objArrArr.length;
        i7 = 0;
        while (i7 < i5) {
            Object[] objArr = objArrArr[i7];
            String str = (String) objArr[5];
            bitmap = null;
            try {
                inputStream = padOverlay.getContext().getAssets().open(new StringBuilder().append("skin/").append(str).toString());
            } catch (Throwable throwable4) {
            Lbb:
                str2 = String.valueOf(throwable4);
                Log.w("McdPad", new StringBuilder("no skin/").append(str).append(": ").append(str2).toString());
            Lde:
                padOverlay.controls.add(new Ctl((String) objArr[0], ((Number) objArr[1]).longValue(), ((Number) objArr[2]).floatValue(), ((Number) objArr[3]).floatValue(), ((Number) objArr[4]).intValue(), bitmap, ((Number) objArr[6]).floatValue(), str));
                i7++;
                continue;
            }
            try {
                bitmap = BitmapFactory.decodeStream(inputStream);
            } catch (Throwable throwable) {
                Throwable throwable2 = throwable;
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable throwable3) {
                    Lba:
                        try {
                            throwable2.addSuppressed(throwable3);
                            throw throwable2;
                        } catch (Throwable th) {
                            goto Lbb;
                        }
                    }
                }
                goto Lba;
            }
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th) {
                    String str2 = String.valueOf(throwable4);
                    Log.w("McdPad", new StringBuilder("no skin/").append(str).append(": ").append(str2).toString());
                }
            }
            goto Lde;
        }
        padOverlay.ringPaint.setStyle(Style.STROKE);
        Paint paint = padOverlay.ringPaint;
        float f = padOverlay.getResources().getDisplayMetrics().density;
        paint.setStrokeWidth(f * 3.0f);
        padOverlay.ringPaint.setColor(-9449613);
        padOverlay.namePaint.setColor(-1644822);
        padOverlay.namePaint.setTextSize(padOverlay.getResources().getDisplayMetrics().density * 12.0f);
        padOverlay.namePaint.setAntiAlias(true);
        padOverlay.namePaint.setShadowLayer(3.0f, 0.0f, 1.0f, -16777216);
        padOverlay.boxPaint.setStyle(Style.STROKE);
        padOverlay.boxPaint.setStrokeWidth(padOverlay.getResources().getDisplayMetrics().density * 2.0f);
        padOverlay.boxPaint.setColor(-1720725645);
    }

    private void applyLayout() {
        float f;
        float f2;
        float f3;
        Iterator iterator = this.controls.iterator();
        while (iterator.hasNext()) {
            Ctl ctl = (Ctl) iterator.next();
            float[] fArr = this.layout.get(ctl.name);
            if (fArr != null) {
                f = fArr[0];
                if (f < 0) {
                    f = ctl.defFx;
                }
            } else {
                f = ctl.defFx;
            }
            ctl.f_fx = f;
            if (fArr != null) {
                f2 = fArr[1];
                if (f2 < 0) {
                    f2 = ctl.defFy;
                }
            } else {
                f2 = ctl.defFy;
            }
            ctl.f_fy = f2;
            f3 = this.layout.scale(ctl.name);
            if (f3 <= 0) {
                f3 = ctl.defScale;
            }
            ctl.scale = f3;
            ctl.skinScale = this.layout.skinScale(ctl.name);
        }
        invalidate();
    }

    private float baseWidth(Ctl ctl) {
        int i3;
        int i = ctl.kind;
        int i2 = this.w;
        if (i == 1) {
            i3 = 1045220557;
        } else {
            i3 = 1027101164;
        }
        return (float) i2 * i3;
    }

    private static float clampAxis(float f) {
        if (f > 1065353216) {
            return 1.0f;
        } else {
            if (f < -1082130432) {
                f = -1.0f;
            }
            return f;
        }
    }

    private float ctlWidth(Ctl ctl) {
        return baseWidth(ctl) * ctl.scale;
    }

    /* renamed from: cx */
    private float mcx(Ctl ctl) {
        return ctl.f_fx * (float) this.w;
    }

    /* renamed from: cy */
    private float mcy(Ctl ctl) {
        return ctl.f_fy * (float) this.h;
    }

    private void draw(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, float f4) {
        if (bitmap == null) {
            return;
        } else {
            float f5 = f3 / (float) bitmap.getWidth();
            float f6 = (float) bitmap.getWidth() * f5;
            float f7 = (float) bitmap.getHeight() * f5;
            canvas.save();
            canvas.rotate(f4, f, f2);
            float f8 = f6 / 2.0f;
            int i2 = (int) (f - f8);
            float f9 = f7 / 2.0f;
            canvas.drawBitmap(bitmap, null, new Rect(i2, (int) (f2 - f9), (int) (f + f8), (int) (f2 + f9)), this.paint);
            canvas.restore();
            return;
        }
    }

    private boolean editTouch(MotionEvent motionEvent) {
        int i6;
        int i7;
        int i = motionEvent.getActionMasked();
        int i2 = motionEvent.getActionIndex();
        int i3 = motionEvent.getPointerId(i2);
        if (i != 0 && i != 5) {
            i6 = -1;
            if (i == 2) {
                i7 = 0;
                while (i7 < motionEvent.getPointerCount()) {
                    if (motionEvent.getPointerId(i7) == this.dragPtr) {
                        i6 = i7;
                    }
                    i7++;
                }
                if (i6 >= 0) {
                    Ctl ctl = find(this.selected);
                    if (ctl != null && this.w > 0 && this.h > 0) {
                        float f = (motionEvent.getX(i6) - this.grabDx) / (float) this.w;
                        float f2 = Math.min(0.9399999976158142f, f);
                        float f3 = Math.max(0.05999999865889549f, f2);
                        float f4 = Math.max(0.05999999865889549f, Math.min(0.9399999976158142f, (motionEvent.getY(i6) - this.grabDy) / (float) this.h));
                        this.layout.put(ctl.name, f3, f4);
                        applyLayout();
                        invalidate();
                    }
                }
                return true;
            } else {
                if (i != 1 && i != 6 && i != 3) {
                    return true;
                } else {
                    this.dragPtr = i6;
                    return true;
                }
            }
        } else {
            float f5 = motionEvent.getX(i2);
            float f6 = motionEvent.getY(i2);
            int i10 = hitIndex(f5, f6);
            if (i10 < 0) {
                return true;
            } else {
                Ctl ctl2 = (Ctl) this.controls.get(i10);
                this.selected = ctl2.name;
                this.dragPtr = i3;
                this.grabDx = f5 - mcx(ctl2);
                this.grabDy = f6 - mcy(ctl2);
                Callbacks callbacks = this.callbacks;
                if (callbacks != null) {
                    callbacks.onSelect(ctl2.name, ctl2.kind);
                }
                invalidate();
                return true;
            }
        }
    }

    private Ctl find(String str) {
        Ctl ctl;
        Iterator iterator = this.controls.iterator();
        while (true) {
            if (iterator.hasNext()) {
                ctl = (Ctl) iterator.next();
                if (ctl.name.equals(str)) {
                    break;
                } else {
                    continue;
                }
            } else {
                return null;
            }
        }
        return ctl;
    }

    private boolean hiddenNow(Ctl ctl) {
        boolean z = this.bootCover;
        if (z && !this.editMode && !"settings".equals(ctl.name)) {
            return true;
        } else {
            if (this.hidden.contains(ctl.name)) {
                return true;
            } else {
                return false;
            }
        }
    }

    private int hitIndex(float f, float f2) {
        int i;
        i = 0;
        while (true) {
            if (i < this.controls.size()) {
                Ctl ctl = (Ctl) this.controls.get(i);
                if (!hiddenNow(ctl)) {
                    float f3 = ctlWidth(ctl) * 0.6200000047683716f;
                    float f4 = f - mcx(ctl);
                    float f5 = f2 - mcy(ctl);
                    if ((f4 * f4) + (f5 * f5) <= f3 * f3) {
                        break;
                    }
                }
                i++;
                continue;
            } else {
                return -1;
            }
        }
        return i;
    }

    private boolean inStickZone(float f, float f2) {
        if (f >= 0) {
            float f3 = (float) this.w;
            if (f <= f3 / 3.0f) {
                int i2 = this.h;
                if (f2 >= (float) i2 / 3.0f && f2 <= (float) i2) {
                    return true;
                }
            }
        }
        return false;
    }

    private boolean isVisualPressed(long j) {
        if (((this.held | this.controllerHeld) | this.controllerHat) & j != 0L) {
            return true;
        } else {
            return false;
        }
    }

    static boolean keep(String str) {
        return "settings".equals(str);
    }

    /* WARNING: 7 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private Bitmap loadKnob() {
        FileInputStream fileInputStream;
        InputStream inputStream;
        InputStream inputStream2;
        String str3;
        String str2;
        Bitmap bitmap = this.knob;
        if (bitmap != null) {
            return bitmap;
        } else {
            String str = this.skinDir;
            if (str != null && !str.isEmpty()) {
                str2 = this.skinDir;
            } else {
                str2 = "skin";
            }
            try {
                fileInputStream = new FileInputStream(new File(getContext().getFilesDir(), new StringBuilder("skins/").append(str2).append("/stick_knob.png").toString()));
            } catch (Throwable th) {
            L51:
                if (this.knob == null) {
                    try {
                        inputStream = getContext().getAssets().open(new StringBuilder("skin/").append(str2).append("/stick_knob.png").toString());
                    } catch (Throwable th) {
                    L8a:
                        if (this.knob == null) {
                            try {
                                inputStream2 = getContext().getAssets().open("skin/stick_knob.png");
                            } catch (Throwable throwable7) {
                                str3 = String.valueOf(throwable7);
                                Log.w("McdPad", new StringBuilder("no stick_knob: ").append(str3).toString());
                                return this.knob;
                            }
                            try {
                                this.knob = BitmapFactory.decodeStream(inputStream2);
                            } catch (Throwable throwable5) {
                                if (inputStream2 != null) {
                                    try {
                                        inputStream2.close();
                                    } catch (Throwable throwable6) {
                                        try {
                                            throwable5.addSuppressed(throwable6);
                                        Lb3:
                                            throw throwable5;
                                        } catch (Throwable th) {
                                            str3 = String.valueOf(throwable7);
                                            Log.w("McdPad", new StringBuilder("no stick_knob: ").append(str3).toString());
                                            return this.knob;
                                        }
                                    }
                                }
                                goto Lb3;
                            }
                            if (inputStream2 != null) {
                                try {
                                    inputStream2.close();
                                } catch (Throwable th) {
                                    String str3 = String.valueOf(throwable7);
                                    Log.w("McdPad", new StringBuilder("no stick_knob: ").append(str3).toString());
                                }
                            }
                        }
                        return this.knob;
                    }
                    try {
                        this.knob = BitmapFactory.decodeStream(inputStream);
                    } catch (Throwable throwable3) {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable throwable4) {
                            L89:
                                try {
                                    throwable3.addSuppressed(throwable4);
                                    throw throwable3;
                                } catch (Throwable th) {
                                    goto L8a;
                                }
                            }
                        }
                        goto L89;
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th) {
                        }
                    }
                }
                goto L8a;
            }
            try {
                this.knob = BitmapFactory.decodeStream(fileInputStream);
            } catch (Throwable throwable) {
                try {
                L50:
                    fileInputStream.close();
                } catch (Throwable throwable2) {
                    try {
                        throwable.addSuppressed(throwable2);
                        throw throwable;
                    } catch (Throwable th) {
                        goto L51;
                    }
                }
                goto L50;
            }
            try {
                fileInputStream.close();
            } catch (Throwable th) {
            }
            goto L51;
        }
    }

    private void push() {
        int i4;
        int i = this.touches.size();
        int[] iArr = new int[i];
        float[] fArr = new float[i];
        float[] fArr2 = new float[i];
        i4 = 0;
        while (i4 < i) {
            int[] iArr2 = (int[]) this.touches.get(i4);
            iArr[i4] = iArr2[0] & 15;
            fArr[i4] = (float) iArr2[1];
            fArr2[i4] = (float) iArr2[2];
            i4++;
        }
        float f = clampAxis(this.controllerDx[0] + this.stickDx[0]);
        float f2 = -clampAxis(this.controllerDy[0] + this.stickDy[0]);
        float[] fArr3 = this.controllerDx;
        float f3 = clampAxis(fArr3[1] + this.stickDx[1]);
        float f4 = -clampAxis(this.controllerDy[1] + this.stickDy[1]);
        int i7 = (int) (f * 32767.0f);
        int i8 = (int) (f2 * 32767.0f);
        int i9 = (int) (f3 * 32767.0f);
        int i10 = (int) (f4 * 32767.0f);
        long j = (this.held | this.controllerHeld) | this.controllerHat;
        try {
            Native.padInput(j, i7, i8, i9, i10, iArr, fArr, fArr2);
        } catch (Throwable throwable) {
            Log.w("McdPad", "padInput threw", throwable);
            return;
        }
    }

    private void releaseHidden() {
        int i3;
        long j;
        long j2;
        int i5;
        Iterator iterator = this.controls.iterator();
        j2 = 0L;
        i3 = 0;
        while (true) {
            boolean z = iterator.hasNext();
            if (z) {
                Ctl ctl = (Ctl) iterator.next();
                if (hiddenNow(ctl)) {
                    if (ctl.kind == 1) {
                        i3 = 1;
                    } else {
                        if (ctl.kind == 2) {
                            j = 61440L;
                        } else {
                            j = ctl.bit;
                        }
                        j2 |= j;
                    }
                }
                continue;
            }
            break;
        }
        if (i3 != 0) {
            float[] fArr = this.stickDx;
            if (fArr[0] == 0) {
                float[] fArr2 = this.stickDy;
                if (fArr2[0] == 0 && fArr[1] == 0 && fArr2[1] == 0) {
                    i5 = 0;
                } else {
                    i5 = 1;
                }
            } else {
                i5 = 1;
            }
        } else {
            i5 = 0;
        }
        if (i3 != 0) {
            this.stickFloat = false;
            int[] iArr = this.stickPtr;
            iArr[1] = -1;
            iArr[0] = -1;
            float[] fArr3 = this.stickDx;
            float[] fArr4 = this.stickDy;
            fArr4[1] = 0.0f;
            fArr3[1] = 0.0f;
            fArr4[0] = 0.0f;
            fArr3[0] = 0.0f;
        }
        long j3 = this.held;
        long j4 = ~j2 & j3;
        this.held = j4;
        if (j4 == j3 && i5 == 0) {
            return;
        } else {
            push();
            return;
        }
    }

    private void stickFloatStart(float f, float f2, int i) {
        this.stickFloat = true;
        this.sfX = f;
        this.sfY = f2;
        int[] iArr = this.stickPtr;
        iArr[0] = i;
        float[] fArr = this.stickDx;
        fArr[0] = 0.0f;
        this.stickDy[0] = 0.0f;
    }

    private int stickIndex(Ctl ctl) {
        return ctl.name.equals("stick_r");
    }

    private void tapPress(long j) {
        this.held = this.held | j;
        push();
        invalidate();
        postDelayed(() -> mlambda$tapPress$0$com_ghjicb_mcd_PadOverlay(j), 150L);
    }

    void cancelAll() {
        this.controllerHeld = 0L;
        this.controllerHat = 0L;
        this.held = 0L;
        this.stickFloat = false;
        int[] iArr = this.stickPtr;
        iArr[1] = -1;
        iArr[0] = -1;
        float[] fArr = this.stickDx;
        float[] fArr2 = this.stickDy;
        fArr2[1] = 0.0f;
        fArr[1] = 0.0f;
        fArr2[0] = 0.0f;
        fArr[0] = 0.0f;
        float[] fArr3 = this.controllerDx;
        fArr3[0] = 0.0f;
        fArr3[1] = 0.0f;
        float[] fArr4 = this.controllerDy;
        fArr4[0] = 0.0f;
        fArr4[1] = 0.0f;
        this.touches.clear();
        this.dragPtr = -1;
        invalidate();
        push();
    }

    void clearSelection() {
        this.selected = null;
    }

    PadLayout currentLayout() {
        return this.layout.copy();
    }

    boolean editMode() {
        return this.editMode;
    }

    /* renamed from: lambda$tapPress$0$com-ghjicb-mcd-PadOverlay */
    void mlambda$tapPress$0$com_ghjicb_mcd_PadOverlay(long j) {
        this.held = this.held & ~j;
        push();
        invalidate();
    }

    protected void onDraw(Canvas canvas) {
        int i7;
        int i9;
        int i10;
        int i11;
        float f10;
        float f11;
        float f15;
        PadOverlay padOverlay;
        Canvas canvas2;
        padOverlay = this;
        canvas2 = canvas;
        if (padOverlay.w != 0) {
            padOverlay.paint.setAlpha(padOverlay.padAlpha);
            Iterator iterator = padOverlay.controls.iterator();
            while (true) {
                boolean z = iterator.hasNext();
                if (z) {
                    Ctl ctl = (Ctl) iterator.next();
                    if (!padOverlay.hiddenNow(ctl)) {
                        f15 = padOverlay.ctlWidth(ctl) * ctl.skinScale;
                        f10 = padOverlay.mcx(ctl);
                        f11 = padOverlay.mcy(ctl);
                        int i2 = ctl.kind;
                        if (i2 == 2) {
                            if (padOverlay.isVisualPressed(ctl.bit)) {
                                f15 *= 0.8799999952316284f;
                            }
                            i11 = 0;
                            while (i11 < 4) {
                                i9 = -1;
                                if (i11 == 2) {
                                    i7 = i9;
                                } else {
                                    if (i11 == 3) {
                                        i7 = 1;
                                    } else {
                                        i7 = 0;
                                    }
                                }
                                float f = (float) i7 * f15;
                                float f2 = f * 0.550000011920929f;
                                if (i11 != 0) {
                                    if (i11 == 1) {
                                        i9 = 1;
                                    } else {
                                        i9 = 0;
                                    }
                                }
                                float f3 = ((float) i9 * f15) * 0.550000011920929f;
                                Bitmap bitmap = ctl.pic;
                                float f4 = f2 + f10;
                                float f5 = f3 + f11;
                                if (i11 == 2) {
                                    i10 = 1132920832;
                                } else {
                                    if (i11 == 3) {
                                        i10 = 1119092736;
                                    } else {
                                        i10 = 0;
                                    }
                                }
                                float f6 = f5;
                                float f7 = i10;
                                float f8 = f4;
                                float f9 = f6;
                                padOverlay.draw(canvas2, bitmap, f8, f9, f15, f7);
                                i11++;
                                canvas2 = canvas;
                            }
                            canvas2 = canvas;
                        } else {
                            if (ctl.kind == 1) {
                                if (padOverlay.stickFloat && padOverlay.stickPtr[0] >= 0) {
                                    f10 = padOverlay.sfX;
                                    f11 = padOverlay.sfY;
                                }
                                float f12 = f10;
                                float f13 = f11;
                                padOverlay.draw(canvas, ctl.pic, f12, f13, f15, 0.0f);
                                Bitmap bitmap2 = padOverlay.loadKnob();
                                if (bitmap2 != null) {
                                    float f14 = padOverlay.stickDx[0] * f15;
                                    padOverlay.draw(canvas, bitmap2, f12 + (f14 * 0.30000001192092896f), f13 + ((padOverlay.stickDy[0] * f15) * 0.30000001192092896f), f15 * 0.41999998688697815f, 0.0f);
                                }
                                padOverlay = this;
                                canvas2 = canvas;
                            } else {
                                if (padOverlay.isVisualPressed(ctl.bit)) {
                                    f15 *= 0.8799999952316284f;
                                }
                                Bitmap bitmap3 = ctl.pic;
                                padOverlay = this;
                                canvas2 = canvas;
                                padOverlay.draw(canvas2, bitmap3, f10, f11, f15, 0.0f);
                            }
                        }
                    }
                    continue;
                }
                break;
            }
            if (padOverlay.editMode) {
                String str = padOverlay.selected;
                if (str != null) {
                    Ctl ctl2 = padOverlay.find(str);
                    if (ctl2 != null) {
                        float f16 = padOverlay.ctlWidth(ctl2) * 0.6600000262260437f;
                        canvas2.drawCircle(padOverlay.mcx(ctl2), padOverlay.mcy(ctl2), f16, padOverlay.ringPaint);
                        canvas2.drawText(ctl2.name, padOverlay.mcx(ctl2) - (padOverlay.namePaint.measureText(ctl2.name) / 2.0f), (padOverlay.mcy(ctl2) - f16) - 6.0f, padOverlay.namePaint);
                    }
                }
            }
        }
    }

    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.w = i;
        this.h = i2;
        if (i3 == 0 && i4 == 0) {
            return;
        } else {
            cancelAll();
            return;
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        String str;
        int i11;
        float f4;
        float f5;
        float f8;
        float f9;
        int i12;
        int i13;
        int i20;
        int i23;
        if (this.editMode) {
            return editTouch(motionEvent);
        } else {
            int i = motionEvent.getActionMasked();
            if (i == 0) {
                float f = getResources().getDisplayMetrics().density * 24.0f;
                if (hitIndex(motionEvent.getX(), motionEvent.getY()) < 0 && (motionEvent.getX() < f || motionEvent.getX() > (float) this.w - f)) {
                    return false;
                }
            }
            int i3 = motionEvent.getActionMasked();
            int i4 = motionEvent.getActionIndex();
            int i5 = motionEvent.getPointerId(i4);
            if (i3 != 0 && i3 != 5) {
                if (i3 == 2) {
                    i13 = 0;
                    while (i13 < motionEvent.getPointerCount()) {
                        int i10 = motionEvent.getPointerId(i13);
                        float f2 = motionEvent.getX(i13);
                        float f3 = motionEvent.getY(i13);
                        i12 = 0;
                        while (i12 < 2) {
                            if (this.stickPtr[i12] == i10) {
                                if (i12 == 0) {
                                    str = "stick_l";
                                } else {
                                    str = "stick_r";
                                }
                                Ctl ctl = find(str);
                                if (ctl != null) {
                                    if (i12 == 0 && this.stickFloat) {
                                        i11 = 1;
                                    } else {
                                        i11 = 0;
                                    }
                                    if (i11 != 0) {
                                        f4 = this.sfX;
                                        f5 = this.sfY;
                                    } else {
                                        f4 = mcx(ctl);
                                        f5 = mcy(ctl);
                                    }
                                    float f6 = ctlWidth(ctl) * 0.30000001192092896f;
                                    f8 = (f2 - f4) / f6;
                                    f9 = (f3 - f5) / f6;
                                    float f7 = (float) Math.sqrt((double) ((f8 * f8) + (f9 * f9)));
                                    if (f7 > 1065353216) {
                                        f8 /= f7;
                                        f9 /= f7;
                                    }
                                    this.stickDx[i12] = f8;
                                    this.stickDy[i12] = f9;
                                }
                            }
                            i12++;
                        }
                        Iterator iterator = this.touches.iterator();
                        while (iterator.hasNext()) {
                            int[] iArr = (int[]) iterator.next();
                            if (iArr[0] == i10) {
                                iArr[1] = (int) f2;
                                iArr[2] = (int) f3;
                            }
                        }
                        i13++;
                    }
                    invalidate();
                    push();
                    return true;
                } else {
                    if (i3 == 3) {
                        this.held = 0L;
                        float[] fArr = this.stickDx;
                        float[] fArr2 = this.stickDy;
                        fArr2[1] = 0.0f;
                        fArr[1] = 0.0f;
                        fArr2[0] = 0.0f;
                        fArr[0] = 0.0f;
                        int[] iArr2 = this.stickPtr;
                        iArr2[1] = -1;
                        iArr2[0] = -1;
                        this.stickFloat = false;
                        this.touches.clear();
                        invalidate();
                        push();
                        return true;
                    } else {
                        if (i3 != 1 && i3 != 6) {
                            return true;
                        } else {
                            if (this.stickFloat) {
                                int[] iArr3 = this.stickPtr;
                                if (iArr3[0] == i5) {
                                    iArr3[0] = -1;
                                    this.stickFloat = false;
                                    this.stickDx[0] = 0.0f;
                                    this.stickDy[0] = 0.0f;
                                }
                            }
                            int i17 = hitIndex(motionEvent.getX(i4), motionEvent.getY(i4));
                            if (i17 >= 0) {
                                Ctl ctl2 = (Ctl) this.controls.get(i17);
                                if (ctl2.kind == 1) {
                                    int i18 = stickIndex(ctl2);
                                    int[] iArr4 = this.stickPtr;
                                    if (iArr4[i18] == i5) {
                                        iArr4[i18] = -1;
                                        this.stickDx[i18] = 0.0f;
                                        this.stickDy[i18] = 0.0f;
                                    }
                                } else {
                                    int i19 = ctl2.kind;
                                    long j = this.held;
                                    if (i19 == 2) {
                                        this.held = j & -61441L;
                                    } else {
                                        this.held = j & ~ctl2.bit;
                                    }
                                }
                            }
                            i20 = this.touches.size() - 1;
                            while (i20 >= 0) {
                                if (((int[]) this.touches.get(i20))[0] == i5) {
                                    this.touches.remove(i20);
                                }
                                i20--;
                            }
                            if (i3 == 1) {
                                this.held = 0L;
                                this.stickFloat = false;
                                float[] fArr3 = this.stickDx;
                                float[] fArr4 = this.stickDy;
                                fArr4[1] = 0.0f;
                                fArr3[1] = 0.0f;
                                fArr4[0] = 0.0f;
                                fArr3[0] = 0.0f;
                                this.touches.clear();
                            }
                            invalidate();
                            push();
                            return true;
                        }
                    }
                }
            } else {
                float f10 = motionEvent.getX(i4);
                float f11 = motionEvent.getY(i4);
                int i21 = hitIndex(f10, f11);
                if (i21 >= 0) {
                    Ctl ctl3 = (Ctl) this.controls.get(i21);
                    if (ctl3.name.equals("settings")) {
                        Runnable runnable = this.onSettings;
                        if (runnable != null) {
                            runnable.run();
                            return true;
                        }
                    }
                    Callbacks callbacks = this.callbacks;
                    if (callbacks != null) {
                        callbacks.onControlDown(ctl3.name, ctl3.kind);
                    }
                    if (ctl3.kind == 1) {
                        int i22 = stickIndex(ctl3);
                        if (i22 == 0) {
                            stickFloatStart(f10, f11, i5);
                        } else {
                            this.stickPtr[i22] = i5;
                            this.stickDx[i22] = 0.0f;
                            this.stickDy[i22] = 0.0f;
                        }
                    } else {
                        if (ctl3.kind == 2) {
                            float f12 = f10 - mcx(ctl3);
                            float f13 = f11 - mcy(ctl3);
                            long j2 = this.held;
                            if (Math.abs(f12) > Math.abs(f13)) {
                                if (f12 > 0) {
                                    i23 = 16384L;
                                } else {
                                    i23 = 4096L;
                                }
                            } else {
                                if (f13 > 0) {
                                    i23 = 32768L;
                                } else {
                                    i23 = 8192L;
                                }
                            }
                            this.held = j2 | i23;
                        } else {
                            this.held = this.held | ctl3.bit;
                        }
                    }
                } else {
                    if (this.stickPtr[0] < 0 && !this.hidden.contains("stick_l") && inStickZone(f10, f11)) {
                        stickFloatStart(f10, f11, i5);
                    } else {
                        this.touches.add(new int[]{i5, (int) f10, (int) f11});
                    }
                }
                invalidate();
                push();
                return true;
            }
        }
    }

    int padAlpha() {
        return this.padAlpha;
    }

    void padButtonDown(long j) {
        long j2 = this.held;
        long j3 = j2 | j;
        if (j2 != j3) {
            this.held = j3;
            Log.mi("McdPad", "DIAG controller down before push 0x" + Long.toHexString(j));
            push();
            Log.mi("McdPad", "DIAG controller down 0x" + Long.toHexString(j));
            if (this.traceLog) {
                Log.mi("McdPad", "controller down 0x" + Long.toHexString(j));
            }
            return;
        } else {
            return;
        }
    }

    void padButtonUp(long j) {
        Log.mi("McdPad", "DIAG controller up enter 0x" + Long.toHexString(j) + " held=0x" + Long.toHexString(this.held));
        long j2 = this.held;
        if (j2 != 0L) {
            this.held = j2 & ~j;
            push();
            Log.mi("McdPad", "DIAG controller up 0x" + Long.toHexString(j));
            if (this.traceLog) {
                Log.mi("McdPad", "controller up 0x" + Long.toHexString(j));
            }
        }
    }

    void releaseControllerInputs() {
        this.controllerHeld = 0L;
        this.controllerHat = 0L;
        this.held = 0L;
        float[] fArr = this.controllerDx;
        fArr[0] = 0.0f;
        fArr[1] = 0.0f;
        float[] fArr2 = this.controllerDy;
        fArr2[0] = 0.0f;
        fArr2[1] = 0.0f;
        push();
    }

    float scaleOf(String str) {
        Ctl ctl = find(str);
        if (ctl == null) {
            return 1.0f;
        } else {
            return ctl.scale;
        }
    }

    void setBootCover(boolean z) {
        if (this.bootCover != z) {
            this.bootCover = z;
            invalidate();
        }
    }

    void setCallbacks(Callbacks callbacks) {
        this.callbacks = callbacks;
    }

    void setControllerHat(long j) {
        this.controllerHat = j;
        push();
    }

    void setEditMode(boolean z) {
        this.editMode = z;
        this.selected = null;
        this.dragPtr = -1;
        if (z) {
            cancelAll();
        }
        invalidate();
    }

    void setHiddenControls(Collection collection) {
        String str2;
        HashSet hashSet = new HashSet();
        if (collection != null) {
            Iterator iterator = collection.iterator();
            while (iterator.hasNext()) {
                String str = (String) iterator.next();
                if (str != null && !keep(str) && find(str) != null) {
                    hashSet.add(str);
                }
            }
        }
        if (hashSet.equals(this.hidden)) {
            return;
        } else {
            this.hidden.clear();
            this.hidden.addAll(hashSet);
            if (this.traceLog) {
                if (hashSet.isEmpty()) {
                    str2 = "(nothing)";
                } else {
                    str2 = hashSet.toString();
                }
                Log.mi("McdPad", new StringBuilder("[scene] pad hides ").append(str2).append(" (the gear and + stay)").toString());
            }
            releaseHidden();
            invalidate();
            return;
        }
    }

    void setLayout(PadLayout padLayout) {
        PadLayout padLayout2;
        if (padLayout == null) {
            padLayout2 = PadLayout.empty();
        } else {
            padLayout2 = padLayout.copy();
        }
        this.layout = padLayout2;
        applyLayout();
    }

    void setOnSettings(Runnable runnable) {
        this.onSettings = runnable;
    }

    void setPadAlpha(int i) {
        int i2 = Math.max(0, Math.min(255, i));
        if (i2 == this.padAlpha) {
            return;
        } else {
            this.padAlpha = i2;
            invalidate();
            return;
        }
    }

    void setSelectedScale(String str, float f) {
        if (str != null) {
            Ctl ctl = find(str);
            if (ctl != null) {
                ctl.scale = PadLayout.clamp(f, 0.5f, 3.0f);
                this.layout.putScale(ctl.name, ctl.scale);
                invalidate();
                return;
            }
        }
    }

    void setSelectedSkinScale(String str, float f) {
        if (str != null) {
            Ctl ctl = find(str);
            if (ctl != null) {
                ctl.skinScale = PadLayout.clamp(f, 0.10000000149011612f, 3.0f);
                this.layout.putSkin(ctl.name, ctl.skinScale);
                invalidate();
                return;
            }
        }
    }

    void setStick(float f, float f2, int i) {
        float f3 = clampAxis(f);
        float f4 = clampAxis(f2);
        this.controllerDx[i] = f3;
        this.controllerDy[i] = f4;
        push();
    }

    void setTraceLog(boolean z) {
        this.traceLog = z;
    }

    float skinScaleOf(String str) {
        Ctl ctl = find(str);
        if (ctl == null) {
            return 1.0f;
        } else {
            return ctl.skinScale;
        }
    }

    void tapGameButton(long j) {
        tapPress(j);
    }

    boolean traceLog() {
        return this.traceLog;
    }
}
