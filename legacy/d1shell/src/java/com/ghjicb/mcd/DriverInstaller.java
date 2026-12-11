package com.ghjicb.mcd;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * The custom Vulkan driver the shell ships inside the APK: Turnip, as an asset, unpacked into the app's own
 * files on the first start and then handed to the host through {@code DM_VK_DRIVER} (adrenotools loads it from
 * there; the pack's env.txt can override it for a test).
 *
 * <p>Why an asset and not a manual copy: the driver used to be pushed into
 * {@code files/drivers/Turnip_Gen8_V39/} by hand, so a fresh install had no driver at all and the app ran on
 * the system one without saying so. Now the APK carries it, {@link #ensure} puts it in the same place (the path
 * the player's own copy already had, so nothing that pointed there breaks), and a size check keeps a truncated
 * copy from being handed to the driver loader.
 *
 * <p>Pure {@code java.io} with an {@link InputStream} parameter on purpose: the unpacking rules (skip when
 * complete, replace when the size is wrong, never leave a half file behind) are the part that must be provably
 * right, so they can be run on the desktop JVM against vectors with a byte array instead of an asset.
 */
final class DriverInstaller {

    /** The asset name inside the APK (build.sh packs res/drivers/... under this name). */
    static final String ASSET = "drivers/Turnip_Gen8_V39/libvulkan_freedreno.so";
    /** The directory under {@code getFilesDir()}: the same place the hand-copied driver lived. */
    static final String DIR = "Turnip_Gen8_V39";
    static final String NAME = "libvulkan_freedreno.so";
    /**
     * The bundled driver's exact length. A different length means either the APK's asset changed (then this
     * constant must be updated: the vectors check that the copy is complete, and a stale constant would make
     * every start re-unpack) or the copy on disk is truncated (then it must be replaced).
     */
    static final long EXPECTED_BYTES = 13997232L;

    private DriverInstaller() {
    }

    /** {@code <filesDir>/drivers/Turnip_Gen8_V39/libvulkan_freedreno.so}, complete or not. */
    static File target(File filesDir) {
        return new File(new File(new File(filesDir, "drivers"), DIR), NAME);
    }

    /** A driver that is there and the right size: the one to hand the host. */
    static boolean ready(File target, long expected) {
        return target != null && target.isFile() && target.length() == expected;
    }

    /**
     * Make sure {@code target} holds the driver, copying {@code in} when it does not.
     *
     * @return the file when it is complete afterwards, {@code null} when the copy failed (no space, a closed
     *         stream): the caller then leaves {@code DM_VK_DRIVER} unset and the host falls back to the system
     *         driver, which is the behaviour of every build before this one
     */
    static File ensure(InputStream in, File target, long expected) {
        if (ready(target, expected)) return target;
        if (in == null || target == null) return null;
        File dir = target.getParentFile();
        if (dir != null && !dir.isDirectory() && !dir.mkdirs() && !dir.isDirectory()) return null;
        File part = new File(target.getPath() + ".partial");
        long total = 0;
        try (OutputStream out = new FileOutputStream(part)) {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                total += n;
            }
        } catch (IOException e) {
            //noinspection ResultOfMethodCallIgnored
            part.delete();
            return null;
        }
        if (total != expected) {
            //noinspection ResultOfMethodCallIgnored
            part.delete();     // a truncated or unexpected asset: never let it become the driver
            return null;
        }
        if (!part.renameTo(target)) {
            //noinspection ResultOfMethodCallIgnored
            target.delete();   // a wrong-size file from an earlier build sits in the way
            if (!part.renameTo(target)) {
                //noinspection ResultOfMethodCallIgnored
                part.delete();
                return null;
            }
        }
        // adrenotools opens it from the app's own process, but keep the mode the old hand copy had
        //noinspection ResultOfMethodCallIgnored
        target.setReadable(true, false);
        return ready(target, expected) ? target : null;
    }
}
