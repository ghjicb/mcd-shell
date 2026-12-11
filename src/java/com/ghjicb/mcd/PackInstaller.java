package com.ghjicb.mcd;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Locale;

public final class PackInstaller {
    public static final String PARTIAL = ".partial";
    public static final long RESERVE_BYTES = 268435456L;
    private long copied;
    private int lastPercent;
    private final Listener listener;
    private final File source;
    private final File target;
    private long total;

    public static interface Listener {

        public abstract void onMessage(String str);

        public abstract void onProgress(long j, long j2, String str);
    }

    public final class AnonymousClass0 implements Comparator {

        public AnonymousClass0() {
            super();
        }

        public final int compare(Object obj, Object obj2) {
            return PackInstaller.lambda$copyTree$1((File) obj, (File) obj2);
        }
    }

    public final class AnonymousClass1 implements Comparator {

        public AnonymousClass1() {
            super();
        }

        public final int compare(Object obj, Object obj2) {
            return PackInstaller.lambda$install$0((File) obj, (File) obj2);
        }
    }

    public static enum Result {
        SKIPPED,
        DONE,
        SOURCE_MISSING,
        SOURCE_EMPTY,
        NO_SPACE,
        FAILED;

        private static final Result[] $VALUES;

        static {
            $VALUES = $values();
        }

        Result() {
        }
    }

    public PackInstaller(File file, File file2, Listener listener) {
        super();
        this.lastPercent = -1;
        this.source = file;
        this.target = file2;
        this.listener = listener;
    }

    /* WARNING: 4 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private void copyFile(File file, File file2) throws IOException {
        RandomAccessFile randomAccessFile2;
        long j2;
        long j4;
        long j = file.length();
        if (file2.isFile() && file2.length() == j) {
            this.copied = this.copied + j;
            progress(file.getName());
            return;
        } else {
            if (file2.isFile() && !file2.delete()) {
                String str = String.valueOf(file2);
                throw new IOException(new StringBuilder("cannot replace ").append(str).toString());
            } else {
                String str2 = file2.getPath();
                File file3 = new File(new StringBuilder().append(str2).append(".partial").toString());
                boolean z = file3.isFile();
                j4 = 0L;
                if (z) {
                    j2 = file3.length();
                } else {
                    j2 = j4;
                }
                if (j2 > j) {
                    if (!file3.delete()) {
                        String str3 = String.valueOf(file3);
                        throw new IOException(new StringBuilder("cannot reset ").append(str3).toString());
                    }
                } else {
                    j4 = j2;
                }
                File file4 = file2.getParentFile();
                if (file4 != null && !file4.isDirectory() && !file4.mkdirs() && !file4.isDirectory()) {
                    String str4 = String.valueOf(file4);
                    throw new IOException(new StringBuilder("cannot create ").append(str4).toString());
                } else {
                    RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
                    try {
                        randomAccessFile2 = new RandomAccessFile(file3, "rw");
                    } catch (Throwable throwable3) {
                    L187:
                        try {
                            randomAccessFile.close();
                        } catch (Throwable throwable4) {
                            throwable3.addSuppressed(throwable4);
                        }
                        throw throwable3;
                    }
                    try {
                        randomAccessFile.seek(j4);
                        randomAccessFile2.seek(j4);
                        byte[] bArr = new byte[1048576];
                        while (true) {
                            int i = randomAccessFile.read(bArr);
                            if (i > 0) {
                                randomAccessFile2.write(bArr, 0, i);
                                long j3 = (long) i;
                                j4 += j3;
                                this.copied = this.copied + j3;
                                progress(file.getName());
                                continue;
                            }
                        }
                L17d:
                    } catch (Throwable throwable) {
                        try {
                            randomAccessFile2.close();
                        } catch (Throwable throwable2) {
                            try {
                            L186:
                                throwable.addSuppressed(throwable2);
                                throw throwable;
                            } catch (Throwable th) {
                                goto L187;
                            }
                        }
                        goto L186;
                    }
                    if (j4 == j) {
                        try {
                            randomAccessFile2.close();
                        } catch (Throwable th) {
                            goto L187;
                        }
                        randomAccessFile.close();
                        if (!file3.renameTo(file2) && (!file2.delete() || !file3.renameTo(file2))) {
                            String str5 = String.valueOf(file3);
                            String str6 = String.valueOf(file2);
                            throw new IOException(new StringBuilder("cannot rename ").append(str5).append(" to ").append(str6).toString());
                        } else {
                            file2.setLastModified(file.lastModified());
                            progress(file2.getName());
                            return;
                        }
                    } else {
                        try {
                            String str7 = String.valueOf(file);
                            throw new IOException(new StringBuilder().append("short copy ").append(str7).append(" (").append(j4).append("/").append(j).append(")").toString());
                        } catch (Throwable th) {
                            goto L17d;
                        }
                    }
                }
            }
        }
    }

    private void copyTree(File file, File file2) throws IOException {
        int i2;
        if (file.isDirectory()) {
            if (!file2.isDirectory() && !file2.mkdirs() && !file2.isDirectory()) {
                String str = String.valueOf(file2);
                throw new IOException(new StringBuilder("cannot create ").append(str).toString());
            } else {
                File[] fileArr = file.listFiles();
                if (fileArr != null) {
                    Arrays.sort(fileArr, (obj, obj2) -> lambda$copyTree$1((File) obj, (File) obj2));
                    int i = fileArr.length;
                    i2 = 0;
                    while (i2 < i) {
                        File file3 = fileArr[i2];
                        copyTree(file3, new File(file2, file3.getName()));
                        i2++;
                    }
                    return;
                } else {
                    String str2 = String.valueOf(file);
                    throw new IOException(new StringBuilder("cannot list ").append(str2).toString());
                }
            }
        } else {
            copyFile(file, file2);
            return;
        }
    }

    public static String describe(File file) {
        String str;
        String str4;
        File file2 = new File(file, ".mcd_pack_state");
        if (!file2.isFile()) {
            if (I18n.sChinese) {
                str = "\u65e0\u6807\u8bb0";
            } else {
                str = "No marking";
            }
            return str;
        } else {
            PackState packState = PackState.parse(readText(file2));
            String str2 = packState.state();
            long j = packState.bytes();
            int i = packState.entries().size();
            str4 = "";
            if (!packState.get("finished", str4).isEmpty()) {
                String str3 = packState.get("finished", str4);
                str4 = new StringBuilder(" finished=").append(str3).toString();
            }
            return new StringBuilder("state=").append(str2).append(" bytes=").append(j).append(" entries=").append(i).append(str4).toString();
        }
    }

    private static void dropStalePartials(File file) {
        int i2;
        File[] fileArr = file.listFiles();
        if (fileArr != null) {
            int i = fileArr.length;
            i2 = 0;
            while (i2 < i) {
                File file2 = fileArr[i2];
                if (file2.isDirectory()) {
                    dropStalePartials(file2);
                } else {
                    if (file2.getName().endsWith(".partial")) {
                        file2.delete();
                    }
                }
                i2++;
            }
        }
    }

    /* renamed from: gb */
    static String mgb(long j) {
        if (j >= 1073741824L) {
            return String.format(Locale.locale_US, "%.1f GB", new Object[]{Double.valueOf((double) j / 1073741824.0)});
        } else {
            if (j >= 1048576L) {
                return String.format(Locale.locale_US, "%.0f MB", new Object[]{Double.valueOf((double) j / 1048576.0)});
            } else {
                return String.format(Locale.locale_US, "%.0f KB", new Object[]{Double.valueOf((double) j / 1024.0)});
            }
        }
    }

    public static boolean hasPlayableAssets(File file) {
        if (file != null && file.isDirectory()) {
            File file2 = new File(file, "RomFS");
            String[] strArr = file2.list();
            if (file2.isDirectory() && strArr != null && strArr.length > 0 && new File(file, "nx2a-data.json").isFile()) {
                return true;
            }
        }
        return false;
    }

    public static boolean isComplete(File file) {
        if (file != null && file.isDirectory()) {
            File file2 = new File(file, ".mcd_pack_state");
            if (!file2.isFile()) {
                return false;
            } else {
                return new PackInstaller(null, file, null).looksComplete(PackState.parse(readText(file2)));
            }
        } else {
            return false;
        }
    }

    static int lambda$copyTree$1(File file, File file2) {
        return file.getName().compareTo(file2.getName());
    }

    static int lambda$install$0(File file, File file2) {
        return file.getName().compareTo(file2.getName());
    }

    private void message(String str) {
        Listener listener = this.listener;
        if (listener != null) {
            listener.onMessage(str);
        }
    }

    private void progress(String str) {
        int i;
        Listener listener = this.listener;
        if (listener != null) {
            long j = this.total;
            if (j <= 0L) {
                i = 100;
            } else {
                i = (int) ((this.copied * 100L) / j);
            }
            if (i != this.lastPercent) {
                this.lastPercent = i;
                listener.onProgress(this.copied, j, str);
                return;
            }
        }
    }

    private PackState readState() {
        File file = stateFile();
        if (!file.isFile()) {
            return null;
        } else {
            return PackState.parse(readText(file));
        }
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private static String readText(File file) {
        RandomAccessFile randomAccessFile;
        String str;
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
        } catch (IOException th) {
            return "";
        }
        try {
            byte[] bArr = new byte[(int) Math.min(file.length(), 65536L)];
            randomAccessFile.readFully(bArr);
            str = new String(bArr, "UTF-8");
        } catch (Throwable throwable) {
            try {
                randomAccessFile.close();
            } catch (Throwable throwable2) {
                try {
                    throwable.addSuppressed(throwable2);
                L2c:
                    throw throwable;
                } catch (IOException th) {
                    return "";
                }
            }
            goto L2c;
        }
        try {
            randomAccessFile.close();
        } catch (IOException th) {
            return "";
        }
        return str;
    }

    public static long sizeOf(File file) {
        long j;
        int i2;
        j = 0L;
        if (file == null) {
            return j;
        } else {
            if (file.isFile()) {
                if (file.getName().endsWith(".partial")) {
                    return j;
                } else {
                    return file.length();
                }
            } else {
                File[] fileArr = file.listFiles();
                if (fileArr == null) {
                    return j;
                } else {
                    int i = fileArr.length;
                    i2 = 0;
                    while (i2 < i) {
                        j += sizeOf(fileArr[i2]);
                        i2++;
                    }
                    return j;
                }
            }
        }
    }

    private void writeFailed(PackState packState, String str) {
        String str2;
        String str3;
        PackState packState2 = PackState.of("failed");
        File file = this.source;
        str3 = "";
        if (file == null) {
            str2 = str3;
        } else {
            str2 = file.getAbsolutePath();
        }
        packState2.put("source", str2);
        File file2 = this.target;
        if (file2 != null) {
            str3 = file2.getAbsolutePath();
        }
        packState2.put("target", str3);
        packState2.put("error", str);
        packState2.put("at", Long.toString(System.currentTimeMillis()));
        if (packState != null) {
            packState2.setEntries(packState.entries());
            packState2.put("bytes", Long.toString(packState.bytes()));
        }
        writeState(packState2);
    }

    private void writeState(PackState packState) {
        String str2;
        String str4;
        if (!this.target.isDirectory() && !this.target.mkdirs() && !this.target.isDirectory()) {
            String str = String.valueOf(this.target);
            if (I18n.sChinese) {
                str2 = "\u65e0\u6cd5\u521b\u5efa\u76ee\u6807\u76ee\u5f55\uff0c\u72b6\u6001\u672a\u5199\u5165\uff1a";
            } else {
                str2 = "Cannot create target directory, state not written: ";
            }
            StringBuilder stringBuilder = new StringBuilder(str2);
            message(stringBuilder.append(str).toString());
            return;
        } else {
            File file = stateFile();
            File file2 = new File(this.target, ".mcd_pack_state.new");
            try {
                writeText(file2, packState.encode());
                if (!file2.renameTo(file) && (!file.delete() || !file2.renameTo(file))) {
                    writeText(file, packState.encode());
                }
            } catch (IOException throwable) {
                String str3 = String.valueOf(throwable);
                if (I18n.sChinese) {
                    str4 = "\u65e0\u6cd5\u5199\u5165\u72b6\u6001\u6587\u4ef6\uff1a";
                } else {
                    str4 = "Cannot write state file: ";
                }
                StringBuilder stringBuilder2 = new StringBuilder(str4);
                message(stringBuilder2.append(str3).toString());
                return;
            }
            return;
        }
    }

    private static void writeText(File file, String str) throws IOException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
        try {
            randomAccessFile.setLength(0L);
            randomAccessFile.write(str.getBytes("UTF-8"));
        } catch (Throwable throwable) {
            try {
                randomAccessFile.close();
            } catch (Throwable throwable2) {
                throwable.addSuppressed(throwable2);
            }
            throw throwable;
        }
        randomAccessFile.close();
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    public Result install() {
        String str2;
        String str3;
        String str5;
        String str7;
        String str9;
        String str12;
        String str13;
        String str20;
        String str22;
        int i6;
        String str24;
        String str25;
        String str27;
        String str29;
        PackState packState = readState();
        if (packState != null && packState.done() && looksComplete(packState)) {
            String str = String.valueOf(this.target);
            if (I18n.sChinese) {
                str2 = "\u5df2\u627e\u5230\u5b8c\u6574\u8d44\u4ea7\uff0c\u8df3\u8fc7\u590d\u5236\uff1a";
            } else {
                str2 = "Complete assets found, skipping copy: ";
            }
            StringBuilder stringBuilder = new StringBuilder(str2);
            message(stringBuilder.append(str).toString());
            return Result.SKIPPED;
        } else {
            File file = this.source;
            if (file != null && file.isDirectory() && this.source.canRead()) {
                try {
                    if (this.source.getCanonicalFile().equals(this.target.getCanonicalFile())) {
                        if (I18n.sChinese) {
                            str3 = "\u6e90\u76ee\u5f55\u4e0e\u76ee\u6807\u76ee\u5f55\u76f8\u540c\uff0c\u65e0\u9700\u590d\u5236";
                        } else {
                            str3 = "Source and target are the same directory, no copy needed";
                        }
                        message(str3);
                        this = Result.SKIPPED;
                    }
                } catch (IOException throwable) {
                    String str4 = String.valueOf(throwable);
                    if (I18n.sChinese) {
                        str5 = "\u65e0\u6cd5\u89e3\u6790\u76ee\u5f55\u8def\u5f84\uff1a";
                    } else {
                        str5 = "Cannot resolve directory path: ";
                    }
                    StringBuilder stringBuilder2 = new StringBuilder(str5);
                    message(stringBuilder2.append(str4).toString());
                    if (!this.target.isDirectory() && !this.target.mkdirs()) {
                        String str6 = String.valueOf(this.target);
                        if (I18n.sChinese) {
                            str7 = "\u65e0\u6cd5\u521b\u5efa\u76ee\u6807\u76ee\u5f55\uff1a";
                        } else {
                            str7 = "Cannot create target directory: ";
                        }
                        StringBuilder stringBuilder3 = new StringBuilder(str7);
                        message(stringBuilder3.append(str6).toString());
                        writeFailed(packState, "cannot create target");
                        return Result.FAILED;
                    } else {
                        long j = sizeOf(this.source);
                        this.total = j;
                        if (j <= 0L) {
                            String str8 = String.valueOf(this.source);
                            if (I18n.sChinese) {
                                str9 = "\u8d44\u4ea7\u6e90\u76ee\u5f55\u662f\u7a7a\u7684\uff1a";
                            } else {
                                str9 = "Asset source directory is empty: ";
                            }
                            StringBuilder stringBuilder4 = new StringBuilder(str9);
                            message(stringBuilder4.append(str8).toString());
                            writeFailed(packState, "source empty");
                            return Result.SOURCE_EMPTY;
                        } else {
                            long j2 = this.target.getUsableSpace();
                            if (j2 > 0L) {
                                long j3 = this.total;
                                if (j2 < 268435456L + j3) {
                                    String str10 = mgb(j3);
                                    String str11 = mgb(j2);
                                    if (I18n.sChinese) {
                                        str12 = "\u53ef\u7528\u7a7a\u95f4\u4e0d\u8db3\uff1a\u9700\u8981 ";
                                    } else {
                                        str12 = "Not enough free space: need ";
                                    }
                                    StringBuilder stringBuilder5 = new StringBuilder(str12);
                                    StringBuilder stringBuilder6 = stringBuilder5.append(str10);
                                    if (I18n.sChinese) {
                                        str13 = "\uff0c\u53ef\u7528 ";
                                    } else {
                                        str13 = ", available ";
                                    }
                                    message(stringBuilder6.append(str13).append(str11).toString());
                                    long j4 = this.total;
                                    writeFailed(packState, new StringBuilder("no space need=").append(j4).append(" usable=").append(j2).toString());
                                    return Result.NO_SPACE;
                                }
                            }
                            PackState packState2 = PackState.of("copying");
                            String str14 = this.source.getAbsolutePath();
                            packState2.put("source", str14);
                            String str15 = this.target.getAbsolutePath();
                            packState2.put("target", str15);
                            String str16 = Long.toString(this.total);
                            packState2.put("bytes", str16);
                            packState2.put("started", Long.toString(System.currentTimeMillis()));
                            writeState(packState2);
                            String str17 = mgb(this.total);
                            String str18 = String.valueOf(this.source);
                            String str19 = String.valueOf(this.target);
                            if (I18n.sChinese) {
                                str20 = "\u5f00\u59cb\u590d\u5236 ";
                            } else {
                                str20 = "Starting copy ";
                            }
                            StringBuilder stringBuilder7 = new StringBuilder(str20);
                            message(stringBuilder7.append(str17).append("\uff1a").append(str18).append(" \u2192 ").append(str19).toString());
                            ArrayList arrayList = new ArrayList();
                            File[] fileArr = this.source.listFiles();
                            if (fileArr == null) {
                                String str21 = String.valueOf(this.source);
                                if (I18n.sChinese) {
                                    str22 = "\u65e0\u6cd5\u5217\u51fa\u6e90\u76ee\u5f55\uff1a";
                                } else {
                                    str22 = "Cannot list source directory: ";
                                }
                                StringBuilder stringBuilder8 = new StringBuilder(str22);
                                message(stringBuilder8.append(str21).toString());
                                writeFailed(packState2, "cannot list source");
                                return Result.FAILED;
                            } else {
                                Arrays.sort(fileArr, (obj, obj2) -> lambda$install$0((File) obj, (File) obj2));
                                try {
                                    int i5 = fileArr.length;
                                    i6 = 0;
                                L20c:
                                    while (true) {
                                        if (i6 < i5) {
                                            File file2 = fileArr[i6];
                                            if (!file2.getName().endsWith(".partial")) {
                                                copyTree(file2, new File(this.target, file2.getName()));
                                                arrayList.add(file2.getName());
                                            }
                                        }
                                    }
                                } catch (IOException throwable2) {
                                    String str26 = String.valueOf(throwable2);
                                    if (I18n.sChinese) {
                                        str27 = "\u590d\u5236\u5931\u8d25\uff1a";
                                    } else {
                                        str27 = "Copy failed: ";
                                    }
                                    StringBuilder stringBuilder11 = new StringBuilder(str27);
                                    message(stringBuilder11.append(str26).toString());
                                    writeFailed(packState2, String.valueOf(throwable2));
                                    return Result.FAILED;
                                }
                                i6++;
                                goto L20c;
                            }
                        }
                    }
                }
                return this;
            } else {
                String str28 = String.valueOf(this.source);
                if (I18n.sChinese) {
                    str29 = "\u8d44\u4ea7\u6e90\u76ee\u5f55\u4e0d\u5b58\u5728\u6216\u4e0d\u53ef\u8bfb\uff1a";
                } else {
                    str29 = "Asset source directory missing or unreadable: ";
                }
                StringBuilder stringBuilder12 = new StringBuilder(str29);
                message(stringBuilder12.append(str28).toString());
                writeFailed(packState, "source missing");
                return Result.SOURCE_MISSING;
            }
        }
    }

    public boolean looksComplete(PackState packState) {
        String str;
        String str2;
        if (packState != null && packState.done()) {
            File file = new File(this.target, "RomFS");
            String[] strArr = file.list();
            if (file.isDirectory() && strArr != null && strArr.length != 0) {
                if (!new File(this.target, "nx2a-data.json").isFile()) {
                    if (I18n.sChinese) {
                        str = "\u7f3a\u5c11 nx2a-data.json\uff0c\u5c06\u91cd\u65b0\u590d\u5236";
                    } else {
                        str = "Missing nx2a-data.json, will copy again";
                    }
                    message(str);
                    return false;
                } else {
                    return true;
                }
            } else {
                if (I18n.sChinese) {
                    str2 = "RomFS \u7f3a\u5931\u6216\u4e3a\u7a7a\uff0c\u5c06\u91cd\u65b0\u590d\u5236";
                } else {
                    str2 = "RomFS missing or empty, will copy again";
                }
                message(str2);
            }
        }
        return false;
    }

    public File stateFile() {
        return new File(this.target, ".mcd_pack_state");
    }
}
