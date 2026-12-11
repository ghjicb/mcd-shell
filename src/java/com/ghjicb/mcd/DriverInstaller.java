package com.ghjicb.mcd;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

final class DriverInstaller {
    static final String ASSET = "drivers/Turnip_Gen8_V39/libvulkan_freedreno.so";
    static final String DIR = "Turnip_Gen8_V39";
    static final long EXPECTED_BYTES = 13997232L;
    static final String NAME = "libvulkan_freedreno.so";

    private DriverInstaller() {
        super();
    }

    /* WARNING: 2 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    static File ensure(InputStream inputStream, File file, long j) {
        FileOutputStream fileOutputStream;
        int i3;
        long j2;
        if (!ready(file, j)) {
            if (inputStream != null && file != null) {
                File file2 = file.getParentFile();
                if (file2 != null && !file2.isDirectory() && !file2.mkdirs() && !file2.isDirectory()) {
                    return null;
                } else {
                    String str = file.getPath();
                    File file3 = new File(new StringBuilder().append(str).append(".partial").toString());
                    try {
                        fileOutputStream = new FileOutputStream(file3);
                    } catch (IOException th) {
                        file3.delete();
                        return null;
                    }
                    try {
                        byte[] bArr = new byte[65536];
                        j2 = 0L;
                    L4b:
                        while (true) {
                            i3 = inputStream.read(bArr);
                            if (i3 > 0) {
                                fileOutputStream.write(bArr, 0, i3);
                            }
                        }
                    } catch (Throwable throwable) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable throwable2) {
                            try {
                                throwable.addSuppressed(throwable2);
                            L8b:
                                throw throwable;
                            } catch (IOException th) {
                                file3.delete();
                                return null;
                            }
                        }
                        goto L8b;
                    }
                    j2 += (long) i3;
                    goto L4b;
                }
            }
            return null;
        }
        return file;
    }

    static boolean ready(File file, long j) {
        if (file != null && file.isFile() && file.length() == j) {
            return true;
        } else {
            return false;
        }
    }

    static File target(File file) {
        return new File(new File(new File(file, "drivers"), "Turnip_Gen8_V39"), "libvulkan_freedreno.so");
    }
}
