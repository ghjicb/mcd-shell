package com.ghjicb.mcd;

import android.content.res.AssetManager;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

/**
 * The patch layer the host cannot start without: {@code assets/mods/} carries the rewriter's output for the
 * three modules ({@code *.fixups.tsv}, {@code *.sites.tsv}, {@code *.gates.tsv}, {@code *.cuts.tsv},
 * {@code *.obs.tsv} and {@code *.patched.bin}). {@code loader.c} dies without {@code *.fixups.tsv}
 * ({@code read_layout}, loader.c:214) and {@code *.patched.bin} ({@code map_image}, loader.c:660), so a fresh
 * install whose assets were just the game's own files aborted on the first start with
 * {@code FATAL open .../mods/main.fixups.tsv}.
 *
 * <p>This unpacks that layer once into {@code <external files>/mods/} — where a pack that happened to carry a
 * {@code mods/} directory would have put it — and leaves {@code .mods_state} so later starts cost one read and
 * one compare. The unpacking rules are the same shape as {@link DriverInstaller}'s: skip when the marker
 * matches, write through {@code .partial} and rename (a half file is never handed to the loader), and report
 * failure instead of throwing away a working copy.
 *
 * <p>{@code build_src.sha256} is deliberately not shipped: {@code loader.c} never reads it, it is the
 * rewriter's record of the sources it ran on.
 */
final class ModsInstaller {

    /** The asset directory inside the APK (build.sh packs res/mods/ under this name). */
    static final String ASSET_DIR = "mods";
    /** The marker inside the target directory. */
    static final String STATE = ".mods_state";
    static final String VERSION = "6";
    /**
     * Sum of the shipped files' lengths. A copy whose total differs is incomplete (an interrupted first start
     * left {@code .partial} files behind) and is redone; changing what the APK ships means changing this
     * constant and build.sh's check together.
     */
    static final long EXPECTED_BYTES = 164124021L;

    private ModsInstaller() {
    }

    /** {@code <external files>/mods}, or {@code <files>/pack/mods} when there is no external volume. */
    static File target(File externalFiles, File filesDir) {
        File base = externalFiles != null ? externalFiles : new File(filesDir, "pack");
        return new File(base, ASSET_DIR);
    }

    /** The marker says this exact build's layer is there. */
    static boolean ready(File target) {
        if (target == null || !target.isDirectory()) {
            return false;
        }
        File marker = new File(target, STATE);
        if (!marker.isFile()) {
            return false;
        }
        String version = "";
        String bytes = "";
        for (String row : read(marker).split("\n")) {
            int eq = row.indexOf('=');
            if (eq < 0) {
                continue;
            }
            String key = row.substring(0, eq);
            String value = row.substring(eq + 1).trim();
            if (key.equals("version")) {
                version = value;
            } else if (key.equals("bytes")) {
                bytes = value;
            }
        }
        return VERSION.equals(version) && String.valueOf(EXPECTED_BYTES).equals(bytes);
    }

    /**
     * Make the target hold the layer.
     *
     * @return {@code 0} when it was already complete, {@code 1} when it was unpacked now, {@code -1} when the
     *         APK carries no {@code mods/} asset (then the host will die on {@code *.fixups.tsv} and the log
     *         must say so)
     * @throws IOException when a copy failed: the caller logs it and keeps whatever an earlier run left
     */
    /**
     * @param force when true the layer is unpacked even though the marker matches: the caller sets it when the APK
     *              that shipped it is not the APK these files came from (a reinstall or an update). Without this a
     *              build whose patch layer changed but whose total length stayed the same never reached the device.
     */
    static int ensure(AssetManager assets, File target, boolean force) throws IOException {
        if (!force && ready(target)) {
            return 0;
        }
        if (!target.isDirectory() && !target.mkdirs()) {
            throw new IOException("cannot create " + target);
        }
        String[] names = assets.list(ASSET_DIR);
        if (names == null || names.length == 0) {
            return -1;
        }
        long total = 0;
        for (String name : names) {
            File dst = new File(target, name);
            File part = new File(target, name + ".partial");
            try (InputStream in = assets.open(ASSET_DIR + "/" + name);
                 OutputStream out = new FileOutputStream(part)) {
                byte[] buf = new byte[1 << 16];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                }
            }
            if (dst.exists() && !dst.delete()) {
                throw new IOException("cannot replace " + dst);
            }
            if (!part.renameTo(dst)) {
                throw new IOException("cannot rename " + part);
            }
            total += dst.length();
        }
        File marker = new File(target, STATE);
        marker.delete();
        try (Writer w = new OutputStreamWriter(new FileOutputStream(marker), StandardCharsets.UTF_8)) {
            w.write("version=" + VERSION + "\nbytes=" + total + "\n");
        }
        return 1;
    }

    private static String read(File file) {
        try {
            return new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8);
        } catch (IOException e) {
            return "";
        }
    }
}
