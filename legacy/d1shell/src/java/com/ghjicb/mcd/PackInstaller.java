package com.ghjicb.mcd;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * First-run install of the game assets into the app's own external directory.
 *
 * <p>Why a copy and not a move, a rename or a symlink (see APP_ASSETS.md §2):
 * <ul>
 *   <li><b>copy</b> — the source ({@code /storage/emulated/0/Minecraft Dungeons} — the first readable entry of
 *       GameActivity's PACK_CANDIDATES, whose second entry is the port's old 汉化 folder, the player's own
 *       ported pack) stays untouched, and the app then owns a writable pack under
 *       {@code Android/data/<package>/files} that survives a package update and needs no all-files access
 *       at run time. Costs a second copy of the data (~7 GB here).</li>
 *   <li><b>rename</b> — the same volumes, so it would be instant, but it would take the player's pack away
 *       from the folder they maintain and from any other port that still points at it. Rejected.</li>
 *   <li><b>symlink</b> — {@code /storage/emulated/0} is a FUSE mount and refuses {@code symlink(2)}
 *       ({@code EPERM}); a link could not even be created, and the host's {@code fopen} would then depend
 *       on link resolution. Rejected.</li>
 * </ul>
 *
 * <p>How the copy stays cheap and resumable:
 * <ul>
 *   <li>a file already present with the same length is skipped, so a resumed copy only redoes what is
 *       missing and a repeat run over 6.6 GB of RomFS is one {@code stat} per file;</li>
 *   <li>a file is written to {@code <name>.partial} and renamed into place only when complete, so an
 *       interrupted copy never leaves a truncated file that looks finished;</li>
 *   <li>an existing {@code .partial} is appended to (its length is the resume offset), which matters for
 *       the multi-hundred-MB files in RomFS;</li>
 *   <li>{@link PackState} records {@code copying} before the first byte and {@code done} after the last,
 *       so a half-copy is recognised as such and resumed, and a finished one is never repeated.</li>
 * </ul>
 *
 * <p>No Android API here: {@link #install()} is driveable from a JVM test over temporary directories.
 */
public final class PackInstaller {

    /** Suffix of a file that is still being written. */
    public static final String PARTIAL = ".partial";

    /** Free space that must remain after the copy: a full disk would break the game's own saves. */
    public static final long RESERVE_BYTES = 256L * 1024 * 1024;

    public enum Result {
        /** The pack was already complete: nothing was copied. */
        SKIPPED,
        /** The pack is now complete (fresh copy or resumed). */
        DONE,
        /** The source directory is missing or unreadable. */
        SOURCE_MISSING,
        /** The source directory exists but holds nothing: a made-by-hand folder, not an asset tree. */
        SOURCE_EMPTY,
        /** Not enough free space on the target volume. */
        NO_SPACE,
        /** Reading or writing failed; the state file says why and the next start retries. */
        FAILED
    }

    public interface Listener {
        /** A human-readable line for the progress overlay (Chinese). */
        void onMessage(String text);

        /** Progress in bytes; {@code current} is the file being copied, relative to the source root. */
        void onProgress(long done, long total, String current);
    }

    private final File source;
    private final File target;
    private final Listener listener;

    private long copied;
    private long total;
    private int lastPercent = -1;

    public PackInstaller(File source, File target, Listener listener) {
        this.source = source;
        this.target = target;
        this.listener = listener;
    }

    /** The marker file inside the target directory. */
    public File stateFile() {
        return new File(target, PackState.FILE_NAME);
    }

    /**
     * Copies what is missing. Never throws: every failure is reported through the return value and the
     * state marker, because the activity has to decide between retrying, using the old pack, and stopping.
     */
    public Result install() {
        PackState previous = readState();
        if (previous != null && previous.done() && looksComplete(previous)) {
            message("已找到完整资产，跳过复制：" + target);
            return Result.SKIPPED;
        }
        if (source == null || !source.isDirectory() || !source.canRead()) {
            message("资产源目录不存在或不可读：" + source);
            writeFailed(previous, "source missing");
            return Result.SOURCE_MISSING;
        }
        try {
            if (source.getCanonicalFile().equals(target.getCanonicalFile())) {
                message("源目录与目标目录相同，无需复制");
                return Result.SKIPPED;
            }
        } catch (IOException e) {
            message("无法解析目录路径：" + e);
        }
        if (!target.isDirectory() && !target.mkdirs()) {
            message("无法创建目标目录：" + target);
            writeFailed(previous, "cannot create target");
            return Result.FAILED;
        }
        total = sizeOf(source);
        if (total <= 0) {
            // An empty source used to "copy" 0 bytes and finish, which marked the pack done and let the game
            // launch into a files/ without a RomFS. Stop instead and let the activity say what is wrong.
            message("资产源目录是空的：" + source);
            writeFailed(previous, "source empty");
            return Result.SOURCE_EMPTY;
        }
        long usable = target.getUsableSpace();
        if (usable > 0 && usable < total + RESERVE_BYTES) {
            message("可用空间不足：需要 " + gb(total) + "，可用 " + gb(usable));
            writeFailed(previous, "no space need=" + total + " usable=" + usable);
            return Result.NO_SPACE;
        }
        PackState state = PackState.of(PackState.STATE_COPYING);
        state.put("source", source.getAbsolutePath());
        state.put("target", target.getAbsolutePath());
        state.put("bytes", Long.toString(total));
        state.put("started", Long.toString(System.currentTimeMillis()));
        writeState(state);
        message("开始复制 " + gb(total) + "：" + source + " → " + target);

        List<String> top = new ArrayList<>();
        File[] children = source.listFiles();
        if (children == null) {
            message("无法列出源目录：" + source);
            writeFailed(state, "cannot list source");
            return Result.FAILED;
        }
        Arrays.sort(children, (a, b) -> a.getName().compareTo(b.getName()));
        try {
            for (File child : children) {
                if (child.getName().endsWith(PARTIAL)) {
                    continue;   // a leftover of a previous interrupted run of *this* tool, never an asset
                }
                copyTree(child, new File(target, child.getName()));
                top.add(child.getName());
            }
        } catch (IOException e) {
            message("复制失败：" + e);
            writeFailed(state, String.valueOf(e));
            return Result.FAILED;
        }
        // a stale .partial in the target means a file the last run did not finish; if its source is gone
        // the file is not part of this pack, so drop it rather than leave it in RomFS
        dropStalePartials(target);
        PackState done = PackState.of(PackState.STATE_DONE);
        done.put("source", source.getAbsolutePath());
        done.put("target", target.getAbsolutePath());
        done.put("bytes", Long.toString(total));
        done.put("finished", Long.toString(System.currentTimeMillis()));
        done.setEntries(top);
        writeState(done);
        message("复制完成：" + top.size() + " 个顶层条目，" + gb(total));
        return Result.DONE;
    }

    // ---- the three judgements, in one place: 迁移 / 跳过 / 回退 ----

    /**
     * Whether the pack in {@code target} is complete enough to play from, so an update or a later start reuses
     * {@code Android/data/<package>/files} instead of going back to the root folder for a fresh copy.
     *
     * <p>It judges the pack by the two things the host actually needs — a non-empty {@code RomFS} and the
     * {@code nx2a-data.json} launch description — and deliberately NOT by the marker's historical entry list:
     * that list names top-level entries the first copy happened to produce (an old copy wrote a now-absent
     * {@code saves} folder, for instance), and a run started from {@code Android/data} with a perfectly good
     * 6.5 GB RomFS must not be sent back to the root folder just because one such name no longer exists. The
     * marker is still consulted first (a copy in progress is never trusted), but its entry names are not a
     * completeness condition.
     */
    public boolean looksComplete(PackState state) {
        if (state == null || !state.done()) {
            return false;
        }
        File romfs = new File(target, "RomFS");
        String[] inner = romfs.list();
        if (!romfs.isDirectory() || inner == null || inner.length == 0) {
            message("RomFS 缺失或为空，将重新复制");
            return false;
        }
        if (!new File(target, "nx2a-data.json").isFile()) {
            message("缺少 nx2a-data.json，将重新复制");
            return false;
        }
        return true;
    }

    /**
     * Whether {@code dir} already holds the two files the host needs to run a game ({@code RomFS} non-empty and
     * {@code nx2a-data.json} in place), regardless of the marker file. Used so a pack that is already in
     * Android/data is played from there even when the marker is missing or names entries that no longer exist.
     */
    public static boolean hasPlayableAssets(File dir) {
        if (dir == null || !dir.isDirectory()) {
            return false;
        }
        File romfs = new File(dir, "RomFS");
        String[] inner = romfs.list();
        return romfs.isDirectory() && inner != null && inner.length > 0
                && new File(dir, "nx2a-data.json").isFile();
    }

    /**
     * The cheap 跳过 test the activity runs on every start before it even starts a thread: read the marker
     * and confirm its top-level entries exist. No recursive traversal, so a 6.6 GB pack costs ~57 stats.
     */
    public static boolean isComplete(File target) {
        if (target == null || !target.isDirectory()) {
            return false;
        }
        File marker = new File(target, PackState.FILE_NAME);
        if (!marker.isFile()) {
            return false;
        }
        return new PackInstaller(null, target, null).looksComplete(PackState.parse(readText(marker)));
    }

    /** For the activity's log line: what the marker says, without copying anything. */
    public static String describe(File packDir) {
        File marker = new File(packDir, PackState.FILE_NAME);
        if (!marker.isFile()) {
            return "无标记";
        }
        PackState s = PackState.parse(readText(marker));
        return "state=" + s.state() + " bytes=" + s.bytes() + " entries=" + s.entries().size()
                + (s.get("finished", "").isEmpty() ? "" : " finished=" + s.get("finished", ""));
    }

    // ---- file work ----

    private void copyTree(File src, File dst) throws IOException {
        if (src.isDirectory()) {
            if (!dst.isDirectory() && !dst.mkdirs() && !dst.isDirectory()) {
                throw new IOException("cannot create " + dst);
            }
            File[] kids = src.listFiles();
            if (kids == null) {
                throw new IOException("cannot list " + src);
            }
            Arrays.sort(kids, (a, b) -> a.getName().compareTo(b.getName()));
            for (File kid : kids) {
                copyTree(kid, new File(dst, kid.getName()));
            }
            return;
        }
        copyFile(src, dst);
    }

    private void copyFile(File src, File dst) throws IOException {
        long length = src.length();
        if (dst.isFile() && dst.length() == length) {
            copied += length;
            progress(src.getName());
            return;
        }
        if (dst.isFile()) {
            // present but the wrong length and no .partial to resume: a file from a broken run
            if (!dst.delete()) {
                throw new IOException("cannot replace " + dst);
            }
        }
        File part = new File(dst.getPath() + PARTIAL);
        long offset = part.isFile() ? part.length() : 0L;
        if (offset > length) {
            if (!part.delete()) {
                throw new IOException("cannot reset " + part);
            }
            offset = 0L;
        }
        File parent = dst.getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs() && !parent.isDirectory()) {
            throw new IOException("cannot create " + parent);
        }
        try (RandomAccessFile in = new RandomAccessFile(src, "r");
             RandomAccessFile out = new RandomAccessFile(part, "rw")) {
            in.seek(offset);
            out.seek(offset);
            byte[] buf = new byte[1 << 20];
            long pos = offset;
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                pos += n;
                copied += n;
                progress(src.getName());
            }
            if (pos != length) {
                throw new IOException("short copy " + src + " (" + pos + "/" + length + ")");
            }
        }
        if (!part.renameTo(dst)) {
            // rename within one directory on FUSE can fail when the target exists; drop and retry once
            if (!dst.delete() || !part.renameTo(dst)) {
                throw new IOException("cannot rename " + part + " to " + dst);
            }
        }
        if (!dst.setLastModified(src.lastModified())) {
            // cosmetic only: the length is what the skip check uses
        }
        progress(dst.getName());
    }

    private static void dropStalePartials(File dir) {
        File[] kids = dir.listFiles();
        if (kids == null) {
            return;
        }
        for (File kid : kids) {
            if (kid.isDirectory()) {
                dropStalePartials(kid);
            } else if (kid.getName().endsWith(PARTIAL)) {
                if (!kid.delete()) {
                    // harmless: romfs ignores unknown names
                }
            }
        }
    }

    /** Recursive size, ignoring {@code .partial} leftovers so the estimate matches what will be written. */
    public static long sizeOf(File f) {
        if (f == null) {
            return 0L;
        }
        if (f.isFile()) {
            return f.getName().endsWith(PARTIAL) ? 0L : f.length();
        }
        File[] kids = f.listFiles();
        if (kids == null) {
            return 0L;
        }
        long sum = 0L;
        for (File kid : kids) {
            sum += sizeOf(kid);
        }
        return sum;
    }

    // ---- progress ----

    private void progress(String current) {
        if (listener == null) {
            return;
        }
        int percent = total <= 0 ? 100 : (int) (copied * 100L / total);
        // the UI is updated at most once per percent: a 6.6 GB copy is hundreds of thousands of writes
        if (percent == lastPercent) {
            return;
        }
        lastPercent = percent;
        listener.onProgress(copied, total, current);
    }

    private void message(String text) {
        if (listener != null) {
            listener.onMessage(text);
        }
    }

    // ---- the marker ----

    private PackState readState() {
        File marker = stateFile();
        if (!marker.isFile()) {
            return null;
        }
        return PackState.parse(readText(marker));
    }

    private void writeState(PackState state) {
        if (!target.isDirectory() && !target.mkdirs() && !target.isDirectory()) {
            message("无法创建目标目录，状态未写入：" + target);
            return;
        }
        File marker = stateFile();
        File tmp = new File(target, PackState.FILE_NAME + ".new");
        try {
            writeText(tmp, state.encode());
            if (!tmp.renameTo(marker)) {
                if (!marker.delete() || !tmp.renameTo(marker)) {
                    writeText(marker, state.encode());
                }
            }
        } catch (IOException e) {
            message("无法写入状态文件：" + e);
        }
    }

    private void writeFailed(PackState previous, String why) {
        PackState state = PackState.of(PackState.STATE_FAILED);
        state.put("source", source == null ? "" : source.getAbsolutePath());
        state.put("target", target == null ? "" : target.getAbsolutePath());
        state.put("error", why);
        state.put("at", Long.toString(System.currentTimeMillis()));
        if (previous != null) {
            state.setEntries(previous.entries());
            state.put("bytes", Long.toString(previous.bytes()));
        }
        writeState(state);
    }

    private static String readText(File f) {
        try (RandomAccessFile in = new RandomAccessFile(f, "r")) {
            byte[] buf = new byte[(int) Math.min(f.length(), 64 * 1024)];
            in.readFully(buf);
            return new String(buf, "UTF-8");
        } catch (IOException e) {
            return "";
        }
    }

    private static void writeText(File f, String text) throws IOException {
        try (RandomAccessFile out = new RandomAccessFile(f, "rw")) {
            out.setLength(0);
            out.write(text.getBytes("UTF-8"));
        }
    }

    static String gb(long bytes) {
        if (bytes >= 1073741824L) {
            return String.format(java.util.Locale.US, "%.1f GB", bytes / 1073741824.0);
        }
        if (bytes >= 1048576L) {
            return String.format(java.util.Locale.US, "%.0f MB", bytes / 1048576.0);
        }
        return String.format(java.util.Locale.US, "%.0f KB", bytes / 1024.0);
    }
}
