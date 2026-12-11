package com.ghjicb.mcd;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.List;

/**
 * The shell's own settings, the ones the in-game panel (SettingsPanel) drives, and the environment rows
 * that carry them into the host.
 *
 * <p>How a setting reaches the host:
 * <ul>
 *   <li>{@link #envRows()} is the app's first-class path: {@code Native.start}'s {@code String[] env} is set
 *       with {@code setenv} before the host boots (jni_android.c:27-40).</li>
 *   <li>{@link #writeEnvFile(File)} writes the same rows into the data pack's {@code env.txt}, which the host
 *       reads after the launch array (front_player.c, {@code host_start_common}) and {@code setenv} with
 *       overwrite=1, so the file wins. The shell's rows live in one delimited block at the end of the file;
 *       every other line of the pack's own env.txt is kept byte for byte.</li>
 *   <li>Rows the host reads live (DM_PRESENT_FILL, DM_FPS_PIN) are also pushed through {@code Native.setEnv}
 *       right after a tap, so they take effect on the next frame.</li>
 * </ul>
 */
final class ShellSettings {

    private static final String TAG = "McdSettings";

    private static final String PREFS = "mcd_shell";
    private static final String K_FPS = "fps_pin";
    private static final String K_OPMODE = "opmode";
    private static final String K_FPS_OVERLAY = "fps_overlay";
    private static final String K_RUMBLE = "rumble";
    private static final String K_PAD_LAYOUT = "pad_layout";
    private static final String K_PAD_SHOWN = "pad_shown";
    private static final String K_PAD_ALPHA = "pad_alpha";
    private static final String K_TOUCH_TRACE = "touch_trace";

    /** The frame rate steps, in the panel's order: 自动 (no pin) / 120 (experimental) / 60 / 30. */
    static final int[] FPS_STEPS = {0, 120, 60, 30};
    static final String[] FPS_LABELS = {"自动", "120 实验", "60", "30"};

    private static final String BLOCK_BEGIN =
            "# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----";
    private static final String BLOCK_END = "# ---- end mcd shell settings ----";

    private final SharedPreferences prefs;

    private int fpsPin;
    private int opMode;   // 1 = docked (console, 1920x1080), 0 = handheld (1280x720): the host's dm_opmode
    /** What the host says is in force (perfPinGet): -1 unknown, 0 = adapts on its own, else 60/40/30. */
    private int fpsEffective = -1;
    private boolean fpsOverlay, rumble;
    private PadLayout padLayout;
    /** 按键不透明度: 0..255 on the buttons and sticks (153 = the 60% every earlier build hardcoded). */
    private int padAlpha;
    private boolean padShown;
    private boolean touchTrace;
    /**
     * The bundled driver's unpacked path, or null for the host's system driver (DriverInstaller). It reaches the
     * host through the launch array only.
     */
    private String vkDriver;

    ShellSettings(Context context) {
        prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        fpsPin = normalizePin(prefs.getInt(K_FPS, 0));
        opMode = prefs.getInt(K_OPMODE, 1) != 0 ? 1 : 0;
        fpsOverlay = prefs.getBoolean(K_FPS_OVERLAY, false);
        rumble = prefs.getBoolean(K_RUMBLE, false);
        // The player's own layout wins. Only when this install has none (a fresh install / cleared data) does the
        // baked-in default from assets/pad_layout.txt apply — so an update never overwrites a layout the player made.
        String storedLayout = prefs.getString(K_PAD_LAYOUT, null);
        padLayout = PadLayout.parse(storedLayout != null ? storedLayout : readBuiltinLayout(context));
        padAlpha = Math.max(0, Math.min(255, prefs.getInt(K_PAD_ALPHA, 153)));
        padShown = prefs.getBoolean(K_PAD_SHOWN, true);
        touchTrace = prefs.getBoolean(K_TOUCH_TRACE, true);
    }

    // ---- the 「操控」section: FPS readout / the player's layout / rumble / pad shown / opacity ----

    boolean fpsOverlay() {
        return fpsOverlay;
    }

    void setFpsOverlay(boolean on) {
        fpsOverlay = on;
        prefs.edit().putBoolean(K_FPS_OVERLAY, on).apply();
    }

    boolean rumble() {
        return rumble;
    }

    void setRumble(boolean on) {
        rumble = on;
        prefs.edit().putBoolean(K_RUMBLE, on).apply();
    }

    boolean touchTrace() {
        return touchTrace;
    }

    void setTouchTrace(boolean on) {
        touchTrace = on;
        prefs.edit().putBoolean(K_TOUCH_TRACE, on).apply();
    }

    PadLayout padLayout() {
        return padLayout;
    }

    boolean padShown() { return padShown; }

    void setPadShown(boolean on) {
        padShown = on;
        prefs.edit().putBoolean(K_PAD_SHOWN, on).apply();
    }

    int padAlpha() {
        return padAlpha;
    }

    void setPadAlpha(int alpha) {
        int a = Math.max(0, Math.min(255, alpha));
        if (a == padAlpha) return;
        padAlpha = a;
        prefs.edit().putInt(K_PAD_ALPHA, a).apply();
    }

    void setPadLayout(PadLayout layout) {
        padLayout = layout == null ? PadLayout.empty() : layout.copy();
        prefs.edit().putString(K_PAD_LAYOUT, padLayout.encode()).apply();
    }

    /** What the 按键布局 row says: how many controls the player moved. */
    String layoutLabel() {
        int n = padLayout.size();
        return n == 0 ? "默认布局" : ("已自定义 " + n + " 个按键");
    }

    // ---- the values the panel shows ----

    int fpsPin() {
        return fpsPin;
    }

    int opMode() {
        return opMode;
    }

    int fpsEffective() {
        return fpsEffective;
    }

    void setFpsEffective(int reported) {
        fpsEffective = reported < 0 ? -1 : reported;
    }

    String fpsEffectiveLabel() {
        if (fpsEffective < 0) return "未知";
        if (fpsEffective == 0) return "自适应（60 档地板）";
        return fpsEffective + " fps";
    }

    boolean hasFpsChoice() {
        return prefs.contains(K_FPS);
    }

    void setFpsPin(int fps) {
        fpsPin = normalizePin(fps);
        prefs.edit().putInt(K_FPS, fpsPin).apply();
    }

    void setOpMode(int docked) {
        opMode = docked != 0 ? 1 : 0;
        prefs.edit().putInt(K_OPMODE, opMode).apply();
    }

    /** The pin's slot in {@link #FPS_STEPS}; an unexpected host value shows as 自动. */
    int fpsIndex() {
        for (int i = 0; i < FPS_STEPS.length; i++) if (FPS_STEPS[i] == fpsPin) return i;
        return 0;
    }

    /** 0 = the host's adaptive rate; 120 is the experimental step. Anything else is 自动. */
    static int normalizePin(int v) {
        return HostEnv.normalizePin(v);
    }

    // ---- into the host: the launch array ----

    /**
     * The rows {@code Native.start} sets before the host boots. Only non-default values are handed over.
     */
    String[] envRows() {
        return HostEnv.rows(fpsPin, vkDriver).toArray(new String[0]);
    }

    /** The driver row is launch-array only; null or empty = the system driver. */
    void setVkDriverPath(String path) {
        vkDriver = path == null || path.isEmpty() ? null : path;
    }

    String vkDriverPath() {
        return vkDriver;
    }

    // ---- into the host: the pack's env.txt ----

    /**
     * Rewrite the shell's block in the pack's {@code env.txt}. Every line outside the block is kept as it is;
     * the file is written atomically and the first rewrite leaves {@code env.txt.shellbak} behind.
     */
    void writeEnvFile(File packDir) {
        if (packDir == null || !packDir.isDirectory()) return;
        File file = new File(packDir, "env.txt");
        String current = "";
        try {
            if (file.length() > (1 << 20)) {
                Log.w(TAG, "env.txt is larger than 1 MiB, leaving it alone: " + file);
                return;
            }
            if (file.isFile()) {
                byte[] buf = new byte[(int) Math.min(file.length(), 1 << 20)];
                try (InputStream in = new FileInputStream(file)) {
                    int n = 0, r;
                    while (n < buf.length && (r = in.read(buf, n, buf.length - n)) > 0) n += r;
                    current = new String(buf, 0, n, StandardCharsets.UTF_8);
                }
            }
        } catch (IOException e) {
            Log.w(TAG, "cannot read " + file, e);
            return;
        }

        String text = EnvFile.merge(current, blockRows());

        try {
            if (file.isFile()) {
                File bak = new File(packDir, "env.txt.shellbak");
                if (!bak.isFile()) copy(file, bak);
            }
            File tmp = new File(packDir, "env.txt.new");
            try (OutputStream os = new FileOutputStream(tmp)) {
                os.write(text.getBytes(StandardCharsets.UTF_8));
            }
            if (!tmp.renameTo(file)) {
                try (OutputStream os = new FileOutputStream(file)) {
                    os.write(text.getBytes(StandardCharsets.UTF_8));
                }
                tmp.delete();
            }
        } catch (IOException e) {
            Log.w(TAG, "cannot write " + file, e);
        }
    }

    /** The block's rows: the same lines as the launch array (HostEnv.rows), one source of truth. */
    private List<String> blockRows() {
        return HostEnv.rows(fpsPin, null);
    }

    private static void copy(File src, File dst) throws IOException {
        try (InputStream in = new FileInputStream(src); OutputStream out = new FileOutputStream(dst)) {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        }
    }

    /** The layout baked into the APK (assets/pad_layout.txt), used only when the player has no saved layout. */
    private static String readBuiltinLayout(Context ctx) {
        if (ctx == null) return null;
        try (InputStream in = ctx.getAssets().open("pad_layout.txt")) {
            java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
            String t = new String(bo.toByteArray(), StandardCharsets.UTF_8).trim();
            return t.isEmpty() ? null : t;
        } catch (Throwable t) {
            Log.w(TAG, "no baked-in pad_layout.txt: using the built-in table", t);
            return null;
        }
    }

    /** The rows as the panel's footer shows them (debug aid: the same lines the host will see). */
    String describe() {
        StringBuilder sb = new StringBuilder();
        for (String row : envRows()) {
            if (sb.length() > 0) sb.append(' ');
            sb.append(row);
        }
        return sb.length() == 0 ? "（全部默认）" : sb.toString();
    }
}
