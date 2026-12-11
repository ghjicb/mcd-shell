package com.ghjicb.mcd;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

final class ShellLog {
    static final int MAX_BYTES = 262144;
    static final String NAME = "shell.log";

    private ShellLog() {
        super();
    }

    static long append(File file, String str, int i) throws IOException {
        int i5;
        String str2;
        int i7;
        int i8;
        String str4;
        i7 = 0;
        if (file != null && file.isFile() && file.length() > 0L) {
            long j = Math.min(file.length(), Math.max((long) i, 4096L));
            FileInputStream fileInputStream = new FileInputStream(file);
            int i3 = (int) j;
            try {
                byte[] bArr = new byte[i3];
                i5 = i7;
                while (true) {
                    if (i5 < i3) {
                        int i4 = fileInputStream.read(bArr, i5, i3 - i5);
                        if (i4 > 0) {
                            i5 += i4;
                            continue;
                        }
                    }
                    break;
                }
                str2 = new String(bArr, i7, i5, StandardCharsets.UTF_8);
            } catch (Throwable throwable) {
                try {
                    fileInputStream.close();
                } catch (Throwable throwable2) {
                    throwable.addSuppressed(throwable2);
                }
                throw throwable;
            }
            fileInputStream.close();
        } else {
            str2 = "";
        }
        if (str == null) {
            str = "";
        }
        str4 = new StringBuilder(str2).append(str).toString();
        if (i > 0 && (str4.getBytes(StandardCharsets.UTF_8).length - i) > 0) {
            while (i7 < str4.length()) {
                int i6 = str4.indexOf(10, i7);
                if (i6 < 0) {
                    i7 = str4.length();
                } else {
                    i7 = i6 + 1;
                }
                String str3 = str4.substring(i7);
                if (str3.getBytes(StandardCharsets.UTF_8).length <= i) {
                    str4 = str3;
                } else {
                    continue;
                }
                break;
            }
            if (str4.getBytes(StandardCharsets.UTF_8).length > i) {
                byte[] bArr2 = str4.getBytes(StandardCharsets.UTF_8);
                i8 = bArr2.length - i;
                while (i8 < bArr2.length && (bArr2[i8] & 192) == 128) {
                    i8++;
                }
                str4 = new String(bArr2, i8, bArr2.length - i8, StandardCharsets.UTF_8);
            }
        }
        if (file != null) {
            File file2 = file.getParentFile();
            if (file2 != null && !file2.isDirectory() && !file2.mkdirs() && !file2.isDirectory()) {
                String str5 = String.valueOf(file2);
                throw new IOException(new StringBuilder("cannot create ").append(str5).toString());
            } else {
                String str6 = file.getPath();
                File file3 = new File(new StringBuilder().append(str6).append(".new").toString());
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                try {
                    fileOutputStream.write(str4.getBytes(StandardCharsets.UTF_8));
                } catch (Throwable throwable5) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable throwable6) {
                        throwable5.addSuppressed(throwable6);
                    }
                    throw throwable5;
                }
                fileOutputStream.close();
                if (!file3.renameTo(file)) {
                    FileOutputStream fileOutputStream2 = new FileOutputStream(file);
                    try {
                        fileOutputStream2.write(str4.getBytes(StandardCharsets.UTF_8));
                    } catch (Throwable throwable3) {
                        try {
                            fileOutputStream2.close();
                        } catch (Throwable throwable4) {
                            throwable3.addSuppressed(throwable4);
                        }
                        throw throwable3;
                    }
                    fileOutputStream2.close();
                    file3.delete();
                }
            }
        }
        return (long) str4.getBytes(StandardCharsets.UTF_8).length;
    }

    static void append(File file, String str, String str2, String str3) {
        if (file != null) {
            try {
                append(new File(file, "shell.log"), line(System.currentTimeMillis(), str, str2, str3), 262144);
            } catch (Throwable th) {
            }
        }
    }

    static String formatStack(Throwable throwable) {
        if (throwable == null) {
            return "null throwable\n";
        } else {
            StringWriter stringWriter = new StringWriter();
            PrintWriter printWriter = new PrintWriter(stringWriter);
            throwable.printStackTrace(printWriter);
            printWriter.flush();
            return stringWriter.toString();
        }
    }

    static String line(long j, String str, String str2, String str3) {
        String str4 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.locale_US).format(new Date(j));
        StringBuilder stringBuilder = new StringBuilder().append(str4);
        return stringBuilder.append(" ").append(str).append(" ").append(str2).append(": ").append(str3).append("\n").toString();
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    static String read(File file) {
        FileInputStream fileInputStream;
        String str;
        if (file == null) {
            return "";
        } else {
            File file2 = new File(file, "shell.log");
            if (file2.isFile() && file2.length() > 0L && file2.length() <= 266240L) {
                try {
                    fileInputStream = new FileInputStream(file2);
                } catch (IOException th) {
                    return "";
                }
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[16384];
                    while (true) {
                        int i2 = fileInputStream.read(bArr);
                        if (i2 > 0) {
                            byteArrayOutputStream.write(bArr, 0, i2);
                            continue;
                        }
                        break;
                    }
                    str = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
                } catch (Throwable throwable) {
                    try {
                        fileInputStream.close();
                    } catch (Throwable throwable2) {
                        try {
                            throwable.addSuppressed(throwable2);
                        L58:
                            throw throwable;
                        } catch (IOException th) {
                            return "";
                        }
                    }
                    goto L58;
                }
                try {
                    fileInputStream.close();
                } catch (IOException th) {
                    return "";
                }
                return str;
            } else {
                return "";
            }
        }
    }
}
