package com.ghjicb.mcd;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.provider.MediaStore.Downloads;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

final class LogExporter {

    private LogExporter() {
        super();
    }

    private static void add(StringBuilder stringBuilder, String str, File file) {
        stringBuilder.append("\n===== ").append(str).append(" (").append(file).append(") =====\n");
        if (!file.isFile()) {
            stringBuilder.append("(missing)\n");
            return;
        } else {
            try {
                FileInputStream fileInputStream = new FileInputStream(file);
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = fileInputStream.read(bArr);
                    if (i > 0) {
                        stringBuilder.append(new String(bArr, 0, i, "UTF-8"));
                        continue;
                    }
                    break;
                }
                fileInputStream.close();
            } catch (Throwable throwable) {
                stringBuilder.append("(read failed: ").append(throwable).append(")\n");
            }
            return;
        }
    }

    static void export(Context context) {
        String str = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.locale_US).format(new Date());
        String str2 = new StringBuilder().append("mcd-log-").append(str).append(".txt").toString();
        StringBuilder stringBuilder = new StringBuilder(65536);
        stringBuilder.append("MCD shell log export\n");
        StringBuilder stringBuilder2 = stringBuilder.append("time=").append(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.locale_US).format(new Date()));
        stringBuilder2.append(10);
        stringBuilder.append("package=").append(context.getPackageName()).append(10);
        File file = context.getFilesDir();
        add(stringBuilder, "shell.log", new File(file, "shell.log"));
        File file2 = context.getFilesDir();
        add(stringBuilder, "log.txt", new File(file2, "log.txt"));
        File file3 = context.getExternalFilesDir(null);
        if (file3 != null) {
            add(stringBuilder, "ext/log.txt", new File(file3, "log.txt"));
            add(stringBuilder, "ext/log.prev.txt", new File(file3, "log.prev.txt"));
            add(stringBuilder, "ext/env.txt", new File(file3, "env.txt"));
        }
        try {
            ContentResolver contentResolver = context.getContentResolver();
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", str2);
            contentValues.put("mime_type", "text/plain");
            Uri uri = contentResolver.insert(Downloads.EXTERNAL_CONTENT_URI, contentValues);
            if (uri == null) {
                Toast.makeText(context, "insert failed", 1).show();
                return;
            } else {
                OutputStream outputStream = contentResolver.openOutputStream(uri);
                if (outputStream == null) {
                    Toast.makeText(context, "open failed", 1).show();
                    return;
                } else {
                    outputStream.write(stringBuilder.toString().getBytes("UTF-8"));
                    outputStream.close();
                    Toast.makeText(context, new StringBuilder().append("\u5df2\u5bfc\u51fa\u5230 Download/").append(str2).toString(), 1).show();
                }
            }
        } catch (Throwable throwable) {
            Toast.makeText(context, new StringBuilder().append("\u5bfc\u51fa\u5931\u8d25: ").append(throwable).toString(), 1).show();
        }
    }
}
