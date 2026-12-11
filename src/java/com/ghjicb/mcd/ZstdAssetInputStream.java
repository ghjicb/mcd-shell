package com.ghjicb.mcd;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.os.ParcelFileDescriptor;
import java.io.IOException;
import java.io.InputStream;

public final class ZstdAssetInputStream extends InputStream {
    private long handle;

    static {
        System.loadLibrary("mcdzstd");
    }

    private ZstdAssetInputStream(long j) {
        super();
        this.handle = j;
    }

    private static native void nativeClose(long j);

    private static native long nativeOpen(int i, long j, long j2);

    private static native int nativeRead(long j, byte[] bArr, int i, int i2) throws IOException;

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    public static InputStream open(Context context, String str) throws IOException {
        int i;
        long j;
        ZstdAssetInputStream zstdAssetInputStream;
        int i3;
        Throwable throwable2;
        AssetFileDescriptor assetFileDescriptor = context.getAssets().openFd(str);
        i3 = -1;
        try {
            i = assetFileDescriptor.getParcelFileDescriptor().detachFd();
        } catch (Throwable throwable2) {
            assetFileDescriptor.close();
            if (i3 >= 0) {
                ParcelFileDescriptor.adoptFd(i3).close();
            }
            throw throwable2;
        }
        try {
            j = nativeOpen(i, assetFileDescriptor.getStartOffset(), assetFileDescriptor.getLength());
        } catch (Throwable throwable) {
        L37:
            int i2 = i;
            throwable2 = throwable;
            i3 = i2;
            assetFileDescriptor.close();
            if (i3 >= 0) {
                ParcelFileDescriptor.adoptFd(i3).close();
            }
            throw throwable2;
        }
        if (j == 0L) {
            try {
                throw new IOException("cannot open zstd asset");
            } catch (Throwable th) {
                goto L37;
            }
        }
        try {
            zstdAssetInputStream = new ZstdAssetInputStream(j);
        } catch (Throwable th) {
            assetFileDescriptor.close();
            if (i3 >= 0) {
                ParcelFileDescriptor.adoptFd(i3).close();
            }
            throw throwable2;
        }
        assetFileDescriptor.close();
        return zstdAssetInputStream;
    }

    public void close() throws IOException {
        long j = this.handle;
        this.handle = 0L;
        if (j != 0L) {
            nativeClose(j);
        }
    }

    public int read() throws IOException {
        int i3;
        byte[] bArr = new byte[1];
        if (read(bArr, 0, 1) < 0) {
            i3 = -1;
        } else {
            i3 = bArr[0] & 255;
        }
        return i3;
    }

    public int read(byte[] bArr, int i, int i2) throws IOException {
        if (bArr != null) {
            if (i >= 0 && i2 >= 0 && (i + i2) <= bArr.length) {
                if (i2 == 0) {
                    return 0;
                } else {
                    if (this.handle != 0L) {
                        return nativeRead(this.handle, bArr, i, i2);
                    } else {
                        throw new IOException("stream is closed");
                    }
                }
            } else {
                throw new IndexOutOfBoundsException();
            }
        } else {
            throw new NullPointerException("buffer");
        }
    }

    public long skip(long j) throws IOException {
        long j2;
        j2 = 0L;
        if (j <= j2) {
            return j2;
        } else {
            int i = (int) Math.min(1048576L, j);
            byte[] bArr = new byte[i];
            while (j2 < j) {
                int i2 = read(bArr, 0, (int) Math.min((long) i, j - j2));
                if (i2 >= 0) {
                    j2 += (long) i2;
                    continue;
                }
                break;
            }
            return j2;
        }
    }
}
