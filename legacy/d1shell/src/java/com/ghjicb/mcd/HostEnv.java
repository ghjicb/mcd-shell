package com.ghjicb.mcd;

import java.util.ArrayList;
import java.util.List;

/**
 * The pure half of {@link ShellSettings}: what a given panel state turns into as host environment rows,
 * and the host's own limits on those values.
 *
 * <p>No Android imports on purpose — this is the part that must be provably right, so it can be compiled and
 * run on the desktop JVM against vectors (the same file the phone runs).
 *
 * <p>The rows are set twice by the shell: into {@code Native.start}'s env array (before the host boots, and
 * before the pack's env.txt is read) and into the pack's env.txt block (which the host reads later, with
 * overwrite, so it decides). Rows omitted here are left to the host's default — that is the point: a shell
 * with everything at its default hands the host nothing at all.
 */
final class HostEnv {

    private HostEnv() {
    }

    /** 0 = the host's adaptive rate (no pin); 120 is the experimental step. Anything else is 自动. */
    static int normalizePin(int v) {
        return v == 120 || v == 60 || v == 30 ? v : 0;
    }

    /**
     * The shell's rows for one panel state, in a fixed order. Only keys the shell has an opinion about.
     *
     * @param fpsPin   DM_FPS_PIN (only when pinned; 120 brings the three launch-time rows with it)
     * @param vkDriver the bundled driver's DM_VK_DRIVER path, or null
     */
    static List<String> rows(int fpsPin, String vkDriver) {
        List<String> rows = new ArrayList<>();
        int pin = normalizePin(fpsPin);
        if (pin > 0) rows.add("DM_FPS_PIN=" + pin);
        if (pin == 120) {
            // the 120 step exists only when the host is told to present at 120 Hz (perf_android.c step_base);
            // all three are read once at startup, so this is a relaunch-time set
            rows.add("DM_FPS_ALLOW_120=1");
            rows.add("DM_PRESENT_HZ=120");
            rows.add("DM_VSYNC_HZ=120");
        }
        if (vkDriver != null && !vkDriver.isEmpty()) rows.add("DM_VK_DRIVER=" + vkDriver);
        // t37: the rows this title cannot run without, shipped with the shell instead of left to the porter's
        // env.txt. They hold no path, so they are right on any device: an uncompressed 2D texture has no content
        // path without the first one (the cast's 1x1 BGRA8 constants and the HUD atlas came out as magenta), the
        // replay thread is what keeps the host's own recording off the frame.
        rows.add("DM_NVN_CPU_TEX2D_FIRST_USE=1");
        rows.add("DM_VK_MT_REPLAY=1");
        return rows;
    }
}
