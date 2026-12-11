package com.nx.android.game;

import android.content.Context;
import android.view.Surface;

/**
 * JNI bridge to libdmplay.so.
 *
 * <p>The host registers its exports under the name {@code com_nx_android_game_Native_*},
 * so this class must keep that exact package and name. Only the methods the shell calls
 * are declared; an export this class does not declare is simply never invoked.
 */
public final class Native {

    private Native() {
    }

    /** packPath = the data pack, filesDir = the app's private files, titleId = the game's. */
    public static native boolean start(String packPath, String filesDir, String titleId,
                                       int densityDpi, String[] env, Context context);

    public static native void lifecycle(int state);

    public static native void setSurface(Surface surface);

    public static native void externalSurface(Surface surface);

    public static native boolean key(int a, int b, int c, int d, int e, int f);

    public static native boolean keyScan(int a, int b, int c, int d, int e, int f, int g);

    public static native void padInput(long a, int b, int c, int d, int e,
                                       int[] ints, float[] f1, float[] f2);

    public static native void padDevices(int count);

    public static native void hold(boolean held);

    public static native String textRequest();

    public static native void textResult(boolean ok, String text);

    public static native int frontCaps();

    public static native void perfGameMode(int mode);

    public static native int audioGet();

    public static native void audioSet(int value);

    // ---- the settings panel's rows (exported by the host already: jni_android.c) ----

    /**
     * A menu row's current value (front_player.c dm_menu_get): 4 = the display mode, 1 docked / 0 handheld.
     */
    public static native int menuGet(int what);

    /**
     * Set a menu row (front_player.c dm_menu_mode_set for 4): 4 = the display mode, 1 docked / 0 handheld.
     * The host applies it at once and saves it into the pack's settings.txt.
     *
     * <p>The host's export takes a {@code jdouble} for the value (jni_android.c:153-162), so the signature
     * here must be {@code (int, double)} — a Java {@code (int, int)} would not bind and the call would raise
     * UnsatisfiedLinkError.
     */
    public static native void menuSet(int what, double value);

    /**
     * The frame rate step in force (jni_android.c:338-344): 0 = the host adapts on its own, else 60 / 40 / 30.
     */
    public static native int perfPinGet();

    /**
     * Hold a frame rate step: 0 = free again (the rate adapts), 60 / 40 / 30. The host re-reads the variable
     * every 30 frames, so this takes effect at once. 120 needs the launch-time set (DM_FPS_ALLOW_120=1,
     * DM_PRESENT_HZ=120, DM_VSYNC_HZ=120): a host without them clamps the pin back to 60.
     */
    public static native void perfPinSet(int fps);

    /**
     * The performance counters (jni_android.c:251-262): five longs, [frames presented, generated frames,
     * interval sum in ns, interval count, display refresh cycle in ns]. Read two samples about a second apart.
     */
    public static native long[] perfSample();

    /**
     * One KEY=VALUE row straight into the host's environment (setenv). The present geometry and the frame
     * rate pin read their rows live, so a row set here takes effect at once; rows the host reads once at
     * startup (DM_PRESENT_HZ, DM_VSYNC_HZ, DM_FPS_ALLOW_120) still need the launch array.
     *
     * <p>This export is new (2026-11-27): a host built before it raises UnsatisfiedLinkError. Callers must
     * catch Throwable and fall back to "the launch array next time" — see GameActivity.setEnv.
     */
    public static native void setEnv(String key, String value);
}
