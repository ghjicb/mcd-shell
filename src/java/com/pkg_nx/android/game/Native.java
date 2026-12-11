package com.pkg_nx.android.game;

import android.content.Context;
import android.view.Surface;

/* renamed from: com.nx.android.game.Native */
public final class Native {

    private Native() {
        super();
    }

    public static native int audioGet();

    public static native void audioSet(int i);

    public static native void externalSurface(Surface surface);

    public static native int frontCaps();

    public static native void hold(boolean z);

    public static native boolean key(int i, int i2, int i3, int i4, int i5, int i6);

    public static native boolean keyScan(int i, int i2, int i3, int i4, int i5, int i6, int i7);

    public static native void lifecycle(int i);

    public static native int menuGet(int i);

    public static native void menuSet(int i, double d);

    public static native void padDevices(int i);

    public static native void padInput(long j, int i, int i2, int i3, int i4, int[] iArr, float[] fArr, float[] fArr2);

    public static native void perfGameMode(int i);

    public static native int perfPinGet();

    public static native void perfPinSet(int i);

    public static native long[] perfSample();

    public static native void setEnv(String str, String str2);

    public static native void setSurface(Surface surface);

    public static native boolean start(String str, String str2, String str3, int i, String[] strArr, Context context);

    public static native String textRequest();

    public static native void textResult(boolean z, String str);
}
