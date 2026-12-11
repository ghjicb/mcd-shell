package com.ghjicb.mcd;

import java.util.ArrayList;
import java.util.List;

/**
 * The one text transformation the shell performs on the data pack's {@code env.txt}: replace its own
 * delimited block, keep every other line exactly as it was.
 *
 * <p>Why the pack's file at all: the host reads the launch array first and this file after it, with
 * {@code setenv(..., 1)} (front_player.c:743-772), so the file decides when the porter's rows and the
 * panel's rows name the same key. Rows the host reads once at startup (DM_PRESENT_HZ, DM_VSYNC_HZ,
 * DM_FPS_ALLOW_120) can only be reached from here or from the launch array.
 *
 * <p>Pure text, no Android imports: the transformation is exercised on the desktop JVM (see the
 * verification note in the task report) as well as on the phone.
 */
final class EnvFile {

    static final String BLOCK_BEGIN =
            "# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----";
    static final String BLOCK_END = "# ---- end mcd shell settings ----";

    private EnvFile() {
    }

    /**
     * @param current   the file as it is now (may be empty or null)
     * @param blockRows the shell's rows, in the order they should appear
     * @return the file's new text: the old text with any previous shell block removed, one blank line if the
     * old text did not end in one, the new block, and a final newline
     */
    static String merge(String current, List<String> blockRows) {
        List<String> kept = new ArrayList<>();
        boolean inBlock = false;
        if (current != null && !current.isEmpty()) {
            // split on '\n' only: the pack's lines may hold non-ASCII (the port's Chinese folders) and
            // whatever line ending the porter wrote is not ours to normalise inside the kept lines
            String[] lines = current.split("\n", -1);
            for (int i = 0; i < lines.length; i++) {
                String raw = lines[i];
                String line = raw.endsWith("\r") ? raw.substring(0, raw.length() - 1) : raw;
                String t = line.trim();
                if (t.equals(BLOCK_BEGIN)) {
                    inBlock = true;
                    continue;
                }
                if (t.equals(BLOCK_END)) {
                    inBlock = false;
                    continue;
                }
                if (inBlock) continue;
                if (i == lines.length - 1 && line.isEmpty()) continue;   // the old trailing newline
                kept.add(line);
            }
        }
        StringBuilder sb = new StringBuilder();
        for (String line : kept) sb.append(line).append('\n');
        sb.append(BLOCK_BEGIN).append('\n');
        for (String row : blockRows) sb.append(row).append('\n');
        sb.append(BLOCK_END).append('\n');
        return sb.toString();
    }

    /** The shell's previous block, read back (a debugging aid: what the file said last time). */
    static List<String> blockRowsOf(String current) {
        List<String> out = new ArrayList<>();
        boolean in = false;
        if (current == null) return out;
        for (String raw : current.split("\n", -1)) {
            String t = raw.trim();
            if (t.equals(BLOCK_BEGIN)) {
                in = true;
                continue;
            }
            if (t.equals(BLOCK_END)) {
                in = false;
                continue;
            }
            if (in && !t.isEmpty()) out.add(t);
        }
        return out;
    }

    /**
     * The lines of {@code text} that name one of {@code paths} verbatim, as {@code "N: line"}, with comments and
     * blank lines skipped.
     *
     * <p>What this is for: the first-run copy carries the porter's {@code env.txt} over unchanged, and that file
     * may pin the player's own folder with an absolute path ({@code DM_ROMFS=/storage/emulated/0/…}). The host
     * reads the file after the launch array and with {@code overwrite=1}, so such a row wins and the game keeps
     * reading the folder the pack was copied away from. The shell does not rewrite the player's file (a row that
     * is right for their layout would break); it names the rows so the log can explain it.
     */
    static List<String> rowsNaming(String text, String[] paths) {
        List<String> hits = new ArrayList<>();
        if (text == null || paths == null || paths.length == 0) return hits;
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i].replace("\r", "");
            String t = line.trim();
            if (t.isEmpty() || t.startsWith("#")) continue;
            for (String path : paths) {
                if (path != null && !path.isEmpty() && line.contains(path)) {
                    hits.add((i + 1) + ": " + t);
                    break;
                }
            }
        }
        return hits;
    }
}
