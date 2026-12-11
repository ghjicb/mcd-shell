package com.ghjicb.mcd;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * The shell's own small log, for the two things logcat cannot give the player: a Java crash's stack (the shell
 * is not debuggable, and the player's report is "闪退" with no text) and a slow host call (a hold that blocked
 * the UI thread for a second looks like a freeze, not a crash).
 *
 * <p>It writes {@code <filesDir>/shell.log}: plain text, one event per line, capped at {@link #MAX_BYTES} by
 * dropping whole lines from the front. No Android imports — {@link #formatStack} and {@link #append} run on the
 * desktop JVM, which is how they are tested.
 */
final class ShellLog {

    static final String NAME = "shell.log";
    /** 256 KiB: enough for a crash plus a session of slow-call lines, small enough to paste into a report. */
    static final int MAX_BYTES = 256 * 1024;

    private ShellLog() {
    }

    /** {@code 2026-11-27 16:40:02.123 i McdShell: the panel opened} — the same shape for every line. */
    static String line(long timeMillis, String level, String tag, String text) {
        SimpleDateFormat f = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US);
        return f.format(new Date(timeMillis)) + " " + level + " " + tag + ": " + text + "\n";
    }

    /** A throwable as one text block: the exception, its message and its stack, the way logcat would print it. */
    static String formatStack(Throwable t) {
        if (t == null) return "null throwable\n";
        StringWriter sw = new StringWriter();
        PrintWriter pw = new PrintWriter(sw);
        t.printStackTrace(pw);
        pw.flush();
        return sw.toString();
    }

    /** Append a block to {@code <dir>/shell.log}, keeping the file inside {@link #MAX_BYTES}. */
    static void append(File dir, String level, String tag, String text) {
        if (dir == null) return;
        try {
            append(new File(dir, NAME), line(System.currentTimeMillis(), level, tag, text), MAX_BYTES);
        } catch (Throwable t) {
            // a log that cannot be written must never be the reason a game fails to start
        }
    }

    /**
     * The tested core: read what is there, add {@code text}, and drop whole lines from the front until the
     * result fits {@code maxBytes}. Line-based on purpose: cutting at a byte offset would split a UTF-8
     * Chinese line and make the tail unreadable.
     *
     * @return the length of the file after the write
     */
    static long append(File file, String text, int maxBytes) throws IOException {
        String current = "";
        if (file != null && file.isFile() && file.length() > 0) {
            long keep = Math.min(file.length(), Math.max(maxBytes, 4096L));
            try (InputStream in = new FileInputStream(file)) {
                byte[] buf = new byte[(int) keep];
                int n = 0, r;
                while (n < buf.length && (r = in.read(buf, n, buf.length - n)) > 0) n += r;
                current = new String(buf, 0, n, StandardCharsets.UTF_8);
            }
        }
        String all = current + (text == null ? "" : text);
        if (maxBytes > 0) {
            int over = all.getBytes(StandardCharsets.UTF_8).length - maxBytes;
            if (over > 0) {
                // drop lines from the front until it fits; if one line alone is too long, keep its tail
                int cut = 0;
                while (cut < all.length()) {
                    int eol = all.indexOf('\n', cut);
                    int next = eol < 0 ? all.length() : eol + 1;
                    String tail = all.substring(next);
                    if (tail.getBytes(StandardCharsets.UTF_8).length <= maxBytes) {
                        all = tail;
                        break;
                    }
                    cut = next;
                }
                if (all.getBytes(StandardCharsets.UTF_8).length > maxBytes) {
                    byte[] b = all.getBytes(StandardCharsets.UTF_8);
                    int start = b.length - maxBytes;
                    while (start < b.length && (b[start] & 0xC0) == 0x80) start++;   // do not start mid-character
                    all = new String(b, start, b.length - start, StandardCharsets.UTF_8);
                }
            }
        }
        if (file != null) {
            File parent = file.getParentFile();
            if (parent != null && !parent.isDirectory() && !parent.mkdirs() && !parent.isDirectory()) {
                throw new IOException("cannot create " + parent);
            }
            File tmp = new File(file.getPath() + ".new");
            try (OutputStream out = new FileOutputStream(tmp)) {
                out.write(all.getBytes(StandardCharsets.UTF_8));
            }
            if (!tmp.renameTo(file)) {
                try (OutputStream out = new FileOutputStream(file)) {
                    out.write(all.getBytes(StandardCharsets.UTF_8));
                }
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
            }
        }
        return all.getBytes(StandardCharsets.UTF_8).length;
    }

    /** The whole file as text (for a report); empty when it was never written. */
    static String read(File dir) {
        if (dir == null) return "";
        File f = new File(dir, NAME);
        if (!f.isFile() || f.length() <= 0 || f.length() > MAX_BYTES + 4096) return "";
        try (InputStream in = new FileInputStream(f)) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[1 << 14];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return new String(out.toByteArray(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            return "";
        }
    }
}
