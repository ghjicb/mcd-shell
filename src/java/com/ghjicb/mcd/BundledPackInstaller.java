package com.ghjicb.mcd;

import android.content.Context;
import android.content.res.AssetManager;
import android.os.StatFs;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public final class BundledPackInstaller {
    private static final String BUNDLE = "embedded_pack.bundle.zst";
    private static final String MANIFEST = "embedded_pack_manifest.txt";
    private static final String MARKER = ".mcd_bundled_pack_state";
    private static final String PROGRESS = ".mcd_bundled_pack_progress";
    private static final String VERSION_ASSET = "embedded_pack_version.txt";

    private static final class Entry {
        final File destination;
        final String relativePath;
        final long size;

        Entry(long j, String str, File file) {
            super();
            this.size = j;
            this.relativePath = str;
            this.destination = file;
        }

        boolean isAlreadyComplete() {
            boolean z;
            if (this.destination.isFile() && this.destination.length() == this.size) {
                z = true;
            } else {
                z = false;
            }
            return z;
        }

        long requiredAdditionalBytes(boolean z) {
            long j;
            long j2;
            if (z && isAlreadyComplete()) {
                return 0L;
            } else {
                File file = new File(new StringBuilder().append(this.destination.getPath()).append(".partial").toString());
                if (z && file.isFile()) {
                    j = file.length();
                } else {
                    j = 0L;
                }
                if (j > this.size) {
                    j = 0L;
                }
                if (this.destination.isFile()) {
                    j2 = this.destination.length();
                } else {
                    j2 = 0L;
                }
                long j3 = Math.max(j, j2);
                return Math.max(0L, this.size - j3);
            }
        }
    }

    private BundledPackInstaller() {
        super();
    }

    private static String assetText(Context context, String str) throws IOException {
        InputStream inputStream;
        String str2;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            inputStream = context.getAssets().open(str);
            byte[] bArr = new byte[4096];
            while (true) {
                int i = inputStream.read(bArr);
                if (i != -1) {
                    byteArrayOutputStream.write(bArr, 0, i);
                    continue;
                }
                break;
            }
            str2 = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
        } finally {
            closeQuietly(inputStream);
        }
        return str2;
    }

    private static void closeQuietly(Closeable closeable) {
        if (closeable == null) {
            return;
        } else {
            try {
                closeable.close();
            } catch (IOException throwable) {
            }
            return;
        }
    }

    private static void deleteIfPresent(File file) throws IOException {
        if (file.exists() && !file.delete()) {
            throw new IOException(new StringBuilder().append("cannot replace ").append(file).toString());
        }
    }

    private static void ensureDirectory(File file) throws IOException {
        if (!file.isDirectory() && !file.mkdirs() && !file.isDirectory()) {
            throw new IOException(new StringBuilder().append("cannot create ").append(file).toString());
        }
    }

    private static void ensureParent(File file) throws IOException {
        File file2 = file.getParentFile();
        if (file2 != null && !file2.isDirectory() && !file2.mkdirs() && !file2.isDirectory()) {
            throw new IOException(new StringBuilder().append("cannot create ").append(file2).toString());
        }
    }

    /* WARNING: 8 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    public static Result install(Context context, File file, Listener listener) {
        List list;
        boolean z;
        Iterator iterator;
        Entry entry;
        long j2;
        String str5;
        String str;
        long j;
        String str3;
        String str4;
        byte[] bArr;
        long j7;
        long j8;
        long j9;
        long j10;
        byte[] bArr2;
        long j12;
        Listener listener3;
        long j13;
        String str6;
        Entry entry2;
        Throwable throwable;
        String str7;
        File file2 = file;
        listener3 = listener;
        if (isComplete(context, file)) {
            return Result.SKIPPED;
        } else {
            try {
                ensureDirectory(file2);
                if (listener3 != null) {
                    if (I18n.sChinese) {
                        str = "\u6b63\u5728\u4ece\u5b89\u88c5\u5305\u91ca\u653e\u5b8c\u6574\u8d44\u4ea7";
                    } else {
                        str = "Extracting full assets from the package";
                    }
                    listener3.onMessage(str);
                }
                list = readManifest(context, file);
                String str2 = version(context);
                z = str2.equals(readTextIfPresent(new File(file2, ".mcd_bundled_pack_progress")).trim());
                iterator = list.iterator();
                j12 = 0L;
                j13 = j12;
                j = j13;
                while (true) {
                    if (iterator.hasNext()) {
                        entry2 = (Entry) iterator.next();
                        j13 += entry2.size;
                        j += entry2.requiredAdditionalBytes(z);
                        continue;
                    }
                    break;
                }
                if (new StatFs(file2.getAbsolutePath()).getAvailableBytes() < j) {
                    if (listener3 != null) {
                        StringBuilder stringBuilder = new StringBuilder();
                        if (I18n.sChinese) {
                            str3 = "\u5b58\u50a8\u7a7a\u95f4\u4e0d\u8db3\uff0c\u9700\u8981\u81f3\u5c11 ";
                        } else {
                            str3 = "Not enough storage, need at least ";
                        }
                        StringBuilder stringBuilder2 = stringBuilder.append(str3).append(j);
                        if (I18n.sChinese) {
                            str4 = " \u5b57\u8282";
                        } else {
                            str4 = " bytes";
                        }
                        listener3.onMessage(stringBuilder2.append(str4).toString());
                    }
                    return Result.NO_SPACE;
                } else {
                    writeTextAtomically(new File(file2, ".mcd_bundled_pack_progress"), str2);
                    bArr2 = new byte[1048576];
                }
            } catch (Exception throwable2) {
            L147:
                if (listener3 != null) {
                    StringBuilder stringBuilder3 = new StringBuilder();
                    if (I18n.sChinese) {
                        str7 = "\u8d44\u4ea7\u91ca\u653e\u5931\u8d25\uff1a";
                    } else {
                        str7 = "Asset extraction failed: ";
                    }
                    listener3.onMessage(stringBuilder3.append(str7).append(throwable2).toString());
                }
                return Result.FAILED;
            }
            try {
                entry2 = ZstdAssetInputStream.open(context, "embedded_pack.bundle.zst");
    L142:
        L143:
            } catch (Throwable throwable) {
                try {
                    closeQuietly(entry2);
                    throw throwable;
                } catch (Exception th) {
                    goto L147;
                }
        Lb3:
            }
            try {
                Iterator iterator2 = list.iterator();
                while (true) {
                    if (iterator2.hasNext()) {
                        entry = (Entry) iterator2.next();
                    }
                }
            } catch (Throwable throwable) {
                goto L143;
            }
            if (z) {
                try {
                    if (entry.isAlreadyComplete()) {
                        skipFully(entry2, entry.size);
                        j2 = entry.size;
                    } else {
                    }
                } catch (Throwable th) {
                    goto L142;
                }
                j8 = j12 + j2;
                j7 = j13;
                bArr = bArr2;
                j13 = entry2;
            } else {
                long j3 = j12;
                Listener listener2 = listener3;
                listener3 = entry2;
                long j4 = j3;
                try {
                    installEntry(listener3, entry, bArr2, listener2, j4, j13, z);
                } catch (Throwable throwable) {
                    try {
                    L13c:
                        j13 = listener3;
                    L13d:
                        listener3 = listener2;
                    } catch (Throwable throwable) {
                    }
                    entry2 = j13;
                    goto L143;
                }
                long j5 = j4;
                long j6 = j13;
            Le5:
                j13 = listener3;
                bArr = bArr2;
                j7 = j6;
                try {
                    j8 = j5 + entry.size;
                    if (listener != null) {
                        str5 = entry.relativePath;
                    } else {
                    }
                } catch (Throwable throwable) {
                    try {
                        listener3 = listener;
                    } catch (Throwable th) {
                    }
                    goto L13d;
                }
                listener3 = listener;
                j9 = j8;
                j10 = j7;
                try {
                    listener3.onProgress(j9, j10, str5);
                    entry2 = j13;
                    long j11 = j9;
                    bArr2 = bArr;
                    j13 = j10;
                    j12 = j11;
                } catch (Throwable th) {
                    goto L13c;
                }
                goto Lb3;
            }
            goto Le5;
        }
    }

    private static void installEntry(InputStream inputStream, Entry entry, byte[] bArr, Listener listener, long j, long j2, boolean z) throws IOException {
        FileOutputStream fileOutputStream;
        boolean z2;
        long j4;
        long j5;
        FileOutputStream fileOutputStream2;
        Throwable throwable;
        InputStream inputStream2 = inputStream;
        Entry entry2 = entry;
        byte[] bArr2 = bArr;
        ensureParent(entry2.destination);
        File file = new File(new StringBuilder().append(entry2.destination.getPath()).append(".partial").toString());
        if (!z) {
            deleteIfPresent(entry2.destination);
            deleteIfPresent(file);
        } else {
            if (!entry2.isAlreadyComplete()) {
                deleteIfPresent(entry2.destination);
            }
        }
        if (z && file.isFile()) {
            j4 = file.length();
        } else {
            j4 = 0L;
        }
        if (j4 > entry2.size) {
            deleteIfPresent(file);
            j4 = 0L;
        }
        if (entry2.size == 0L) {
            new FileOutputStream(file).close();
            replace(file, entry2.destination);
            return;
        } else {
            if (j4 == entry2.size) {
                replace(file, entry2.destination);
                return;
            } else {
                skipFully(inputStream2, j4);
                fileOutputStream2 = null;
                try {
                    int i2 = Long.compare(j4, 0L);
                    if (i2 > 0) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    fileOutputStream = new FileOutputStream(file, z2);
                } catch (Throwable throwable) {
                    closeQuietly(fileOutputStream2);
                    throw throwable;
                }
                try {
                    j5 = entry2.size - j4;
                    while (true) {
                        if (j5 > 0L) {
                            int i4 = inputStream2.read(bArr2, 0, (int) Math.min((long) bArr2.length, j5));
                            if (i4 >= 0) {
                                fileOutputStream.write(bArr2, 0, i4);
                                long j3 = (long) i4;
                                j4 += j3;
                                j5 -= j3;
                                if (listener != null) {
                                    listener.onProgress(j + j4, j2, entry2.relativePath);
                                }
                                continue;
                            } else {
                                break;
                            }
                        } else {
                            fileOutputStream.getFD().sync();
                        }
                    }
                    throw new IOException(new StringBuilder().append("pack bundle ended early: ").append(entry2.relativePath).toString());
                } catch (Throwable throwable) {
                    fileOutputStream2 = fileOutputStream;
                    closeQuietly(fileOutputStream2);
                    throw throwable;
                }
                closeQuietly(fileOutputStream);
                if (file.length() == entry2.size) {
                    replace(file, entry2.destination);
                    return;
                } else {
                    throw new IOException(new StringBuilder().append("asset length mismatch: ").append(entry2.relativePath).toString());
                }
            }
        }
    }

    public static boolean isComplete(Context context, File file) {
        boolean z;
        boolean z2;
        z2 = false;
        if (file != null && file.isDirectory()) {
            try {
                File file2 = new File(file, ".mcd_bundled_pack_state");
                if (file2.isFile()) {
                    z = version(context).equals(readText(file2).trim());
                }
            } catch (Exception throwable) {
                return z2;
            }
            if (z) {
                z2 = true;
            }
            return z2;
        }
        return z2;
    }

    private static List readManifest(Context context, File file) throws IOException {
        BufferedReader bufferedReader;
        int i2;
        long j;
        ArrayList arrayList;
        String str4;
        int i7;
        long j3;
        int i5;
        int i6;
        BufferedReader bufferedReader2;
        Throwable throwable;
        AssetManager assetManager = context.getAssets();
        bufferedReader2 = null;
        try {
            bufferedReader = new BufferedReader(new InputStreamReader(assetManager.open("embedded_pack_manifest.txt"), StandardCharsets.UTF_8));
        } catch (Throwable throwable) {
            closeQuietly(bufferedReader2);
            throw throwable;
        }
        try {
            String str = bufferedReader.readLine();
            if (str != null) {
                i5 = 9;
                int i = str.indexOf(i5);
                if (i > 0) {
                    i6 = 0;
                    i2 = Integer.parseInt(str.substring(i6, i));
                    j = Long.parseLong(str.substring(i + 1));
                    String str2 = file.getCanonicalPath();
                    arrayList = new ArrayList(i2);
                    j3 = 0L;
                    while (true) {
                        String str3 = bufferedReader.readLine();
                        if (str3 != null) {
                            if (str3.length() == 0) {
                                continue;
                            } else {
                                int i3 = str3.indexOf(i5);
                                if (i3 > 0) {
                                    int i4 = i3 + 1;
                                    if (i4 < str3.length()) {
                                        long j2 = Long.parseLong(str3.substring(i6, i3));
                                        str4 = str3.substring(i4);
                                        File file2 = new File(file, str4).getCanonicalFile();
                                        if (file2.getPath().startsWith(new StringBuilder().append(str2).append(File.separator).toString())) {
                                            arrayList.add(new Entry(j2, str4, file2));
                                            j3 += j2;
                                            i5 = 9;
                                            i6 = 0;
                                            continue;
                                        } else {
                                            break;
                                        }
                                    }
                                }
                                throw new IOException("bad pack manifest row");
                            }
                        } else {
                            i7 = arrayList.size();
                        }
                    }
                    throw new IOException(new StringBuilder().append("unsafe pack path: ").append(str4).toString());
                } else {
                    throw new IOException("bad pack manifest header");
                }
            } else {
                throw new IOException("missing pack manifest header");
            }
        } catch (Throwable throwable) {
            bufferedReader2 = bufferedReader;
            closeQuietly(bufferedReader2);
            throw throwable;
        }
        if (i7 == i2 && j3 == j) {
            closeQuietly(bufferedReader);
            return arrayList;
        } else {
            try {
                throw new IOException("pack manifest count or size mismatch");
            } catch (Throwable th) {
                bufferedReader2 = bufferedReader;
                closeQuietly(bufferedReader2);
                throw throwable;
            }
        }
    }

    private static String readText(File file) throws IOException {
        FileInputStream fileInputStream;
        String str;
        FileInputStream fileInputStream2;
        Throwable throwable;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        fileInputStream2 = null;
        try {
            fileInputStream = new FileInputStream(file);
        } catch (Throwable throwable) {
            closeQuietly(fileInputStream2);
            throw throwable;
        }
        try {
            byte[] bArr = new byte[4096];
            while (true) {
                int i2 = fileInputStream.read(bArr);
                if (i2 != -1) {
                    byteArrayOutputStream.write(bArr, 0, i2);
                    continue;
                }
                break;
            }
            str = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
        } catch (Throwable throwable) {
            fileInputStream2 = fileInputStream;
            closeQuietly(fileInputStream2);
            throw throwable;
        }
        closeQuietly(fileInputStream);
        return str;
    }

    private static String readTextIfPresent(File file) throws IOException {
        String str;
        if (file.isFile()) {
            str = readText(file).trim();
        } else {
            str = "";
        }
        return str;
    }

    private static void replace(File file, File file2) throws IOException {
        deleteIfPresent(file2);
        if (file.renameTo(file2)) {
            return;
        } else {
            throw new IOException(new StringBuilder().append("cannot replace ").append(file2).toString());
        }
    }

    private static void skipFully(InputStream inputStream, long j) throws IOException {
        byte[] bArr;
        bArr = null;
        while (true) {
            if (j > 0L) {
                long j2 = inputStream.skip(j);
                if (j2 > 0L) {
                    j -= j2;
                    continue;
                } else {
                    if (bArr == null) {
                        bArr = new byte[65536];
                    }
                    int i2 = inputStream.read(bArr, 0, (int) Math.min((long) bArr.length, j));
                    if (i2 >= 0) {
                        j -= (long) i2;
                        continue;
                    } else {
                        break;
                    }
                }
            } else {
                return;
            }
        }
        throw new IOException("pack bundle ended during resume");
    }

    private static String version(Context context) throws IOException {
        return assetText(context, "embedded_pack_version.txt").trim();
    }

    private static void writeTextAtomically(File file, String str) throws IOException {
        FileOutputStream fileOutputStream;
        FileOutputStream fileOutputStream2;
        Throwable throwable;
        File file2 = new File(new StringBuilder().append(file.getPath()).append(".partial").toString());
        deleteIfPresent(file2);
        fileOutputStream2 = null;
        try {
            fileOutputStream = new FileOutputStream(file2);
        } catch (Throwable throwable) {
            closeQuietly(fileOutputStream2);
            throw throwable;
        }
        try {
            fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
            fileOutputStream.getFD().sync();
        } catch (Throwable throwable) {
            fileOutputStream2 = fileOutputStream;
            closeQuietly(fileOutputStream2);
            throw throwable;
        }
        closeQuietly(fileOutputStream);
        replace(file2, file);
    }
}
