package com.ghjicb.mcd;

import android.content.res.AssetManager;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

final class ModsInstaller {
    static final String ASSET_DIR = "mods";
    static final long EXPECTED_BYTES = 164124021L;
    static final String STATE = ".mods_state";
    static final String VERSION = "6";

    private ModsInstaller() {
        super();
    }

    /* WARNING: 3 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    static int ensure(AssetManager assetManager, File file, boolean z) throws IOException {
        File file2;
        FileOutputStream fileOutputStream;
        long j;
        int i5;
        if (!z && ready(file)) {
            return 0;
        } else {
            if (!file.isDirectory() && !file.mkdirs()) {
                String str = String.valueOf(file);
                throw new IOException(new StringBuilder("cannot create ").append(str).toString());
            } else {
                String[] strArr = assetManager.list("mods");
                if (strArr != null && strArr.length != 0) {
                    int i2 = strArr.length;
                    j = 0L;
                    i5 = 0;
                    while (true) {
                        if (i5 < i2) {
                            String str2 = strArr[i5];
                            file2 = new File(file, str2);
                            File file3 = new File(file, new StringBuilder().append(str2).append(".partial").toString());
                            InputStream inputStream = assetManager.open(new StringBuilder("mods/").append(str2).toString());
                            try {
                                fileOutputStream = new FileOutputStream(file3);
                            } catch (Throwable throwable3) {
                            Le4:
                                if (inputStream != null) {
                                    try {
                                        inputStream.close();
                                    } catch (Throwable throwable4) {
                                        throwable3.addSuppressed(throwable4);
                                    }
                                }
                                throw throwable3;
                            }
                            try {
                                byte[] bArr = new byte[65536];
                                while (true) {
                                    int i4 = inputStream.read(bArr);
                                    if (i4 > 0) {
                                        fileOutputStream.write(bArr, 0, i4);
                                        continue;
                                    }
                                }
                            } catch (Throwable throwable) {
                                try {
                                    fileOutputStream.close();
                                } catch (Throwable throwable2) {
                                    try {
                                    Le3:
                                        throwable.addSuppressed(throwable2);
                                        throw throwable;
                                    } catch (Throwable th) {
                                        goto Le4;
                                    }
                                }
                                goto Le3;
                            }
                            try {
                                fileOutputStream.close();
                            } catch (Throwable th) {
                                goto Le4;
                            }
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            if (file2.exists() && !file2.delete()) {
                                break;
                            } else {
                                if (file3.renameTo(file2)) {
                                    j += file2.length();
                                    i5++;
                                    continue;
                                } else {
                                    String str4 = String.valueOf(file3);
                                    throw new IOException(new StringBuilder("cannot rename ").append(str4).toString());
                                }
                            }
                        } else {
                            File file4 = new File(file, ".mods_state");
                            file4.delete();
                            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file4), StandardCharsets.UTF_8);
                            try {
                                outputStreamWriter.write(new StringBuilder().append("version=6\nbytes=").append(j).append("\n").toString());
                            } catch (Throwable throwable5) {
                                try {
                                    outputStreamWriter.close();
                                } catch (Throwable throwable6) {
                                    throwable5.addSuppressed(throwable6);
                                }
                                throw throwable5;
                            }
                            outputStreamWriter.close();
                            return 1;
                        }
                    }
                    String str3 = String.valueOf(file2);
                    throw new IOException(new StringBuilder("cannot replace ").append(str3).toString());
                } else {
                    return -1;
                }
            }
        }
    }

    private static String read(File file) {
        String str;
        try {
            str = new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8);
        } catch (IOException th) {
            return "";
        }
        return str;
    }

    static boolean ready(File file) {
        String str4;
        String str5;
        int i4;
        if (file != null && file.isDirectory()) {
            File file2 = new File(file, ".mods_state");
            if (!file2.isFile()) {
                return false;
            } else {
                String[] strArr = read(file2).split("\n");
                int i2 = strArr.length;
                str4 = "";
                i4 = 0;
                str5 = str4;
                while (i4 < i2) {
                    String str = strArr[i4];
                    int i3 = str.indexOf(61);
                    if (i3 >= 0) {
                        String str2 = str.substring(0, i3);
                        String str3 = str.substring(i3 + 1).trim();
                        if (str2.equals("version")) {
                            str4 = str3;
                        } else {
                            if (str2.equals("bytes")) {
                                str5 = str3;
                            }
                        }
                    }
                    i4++;
                }
                if ("6".equals(str4) && String.valueOf(164124021L).equals(str5)) {
                    return true;
                }
            }
        }
        return false;
    }

    static File target(File file, File file2) {
        if (file == null) {
            file = new File(file2, "pack");
        }
        return new File(file, "mods");
    }
}
