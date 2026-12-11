package com.ghjicb.mcd;

import android.app.Activity;
import android.app.AlertDialog.Builder;
import android.content.Context;
import android.content.DialogInterface;
import android.content.DialogInterface.OnClickListener;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.widget.Toast;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

final class DriverPicker {
    static final String CHOICE_BUILTIN = "builtin";
    static final String CHOICE_CUSTOM = "custom";
    static final String CHOICE_SYSTEM = "system";
    static final String KEY = "driver_choice";
    static final String PREFS = "mcd_shell";
    static final int REQ_PICK = 19780;
    static final String SO_NAME = "libvulkan_freedreno.so";

    class AnonymousClass6 implements OnClickListener {
        final Context val$c;

        AnonymousClass6(Context context) {
            this.val$c = context;
            super();
        }

        public void onClick(DialogInterface dialogInterface, int i) {
            String str;
            boolean z = DriverPicker.customDriver(this.val$c).delete();
            if ("custom".equals(DriverPicker.choice(this.val$c))) {
                DriverPicker.setChoice(this.val$c, "builtin");
            }
            Context context = this.val$c;
            if (z) {
                if (I18n.sChinese) {
                    str = "\u5df2\u5220\u9664\u7528\u6237\u9a71\u52a8";
                } else {
                    str = "User driver deleted";
                }
            } else {
                if (I18n.sChinese) {
                    str = "\u5220\u9664\u5931\u8d25";
                } else {
                    str = "Delete failed";
                }
            }
            Toast.makeText(context, str, 1).show();
        }
    }

    /* renamed from: -$$Nest$smdeleteFlow */
    static void m_$$Nest$smdeleteFlow(Context context) {
        deleteFlow(context);
    }

    /* renamed from: -$$Nest$smpick */
    static void m_$$Nest$smpick(Context context) {
        pick(context);
    }

    private DriverPicker() {
        super();
    }

    static String choice(Context context) {
        SharedPreferences sharedPreferences = prefs(context);
        String str = sharedPreferences.getString("driver_choice", "builtin");
        if (str == null) {
            return "builtin";
        } else {
            return str;
        }
    }

    private static void copy(InputStream inputStream, FileOutputStream fileOutputStream) throws Exception {
        byte[] bArr = new byte[65536];
        while (true) {
            int i = inputStream.read(bArr);
            if (i > 0) {
                fileOutputStream.write(bArr, 0, i);
                continue;
            }
            break;
        }
    }

    static File customDir(Context context) {
        File file = new File(new File(context.getFilesDir(), "drivers"), "user");
        if (!file.isDirectory()) {
            file.mkdirs();
        }
        return file;
    }

    static File customDriver(Context context) {
        return new File(customDir(context), "libvulkan_freedreno.so");
    }

    private static void deleteFlow(Context context) {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        if (!hasCustom(context)) {
            if (I18n.sChinese) {
                str = "\u6ca1\u6709\u53ef\u5220\u9664\u7684\u7528\u6237\u9a71\u52a8";
            } else {
                str = "No user driver to delete";
            }
            Toast.makeText(context, str, 1).show();
            return;
        } else {
            Builder builder = new Builder(context);
            if (I18n.sChinese) {
                str2 = "\u5220\u9664\u7528\u6237\u9a71\u52a8";
            } else {
                str2 = "Delete user driver";
            }
            Builder builder2 = builder.setTitle(str2);
            if (I18n.sChinese) {
                str3 = "\u5220\u9664\u540e\u82e5\u5f53\u524d\u6b63\u9009\u7528\u5b83\uff0c\u5c06\u56de\u9000\u5230\u5185\u7f6e\u9a71\u52a8\u3002\u786e\u5b9a\u5220\u9664\uff1f";
            } else {
                str3 = "After deletion, if it is currently selected it falls back to the built-in driver. Delete?";
            }
            Builder builder3 = builder2.setMessage(str3);
            AnonymousClass5 anonymousClass5 = new OnClickListener() {
                public void onClick(DialogInterface dialogInterface, int i) {
                    String str;
                    boolean z = DriverPicker.customDriver(context).delete();
                    if ("custom".equals(DriverPicker.choice(context))) {
                        DriverPicker.setChoice(context, "builtin");
                    }
                    Context context = context;
                    if (z) {
                        if (I18n.sChinese) {
                            str = "\u5df2\u5220\u9664\u7528\u6237\u9a71\u52a8";
                        } else {
                            str = "User driver deleted";
                        }
                    } else {
                        if (I18n.sChinese) {
                            str = "\u5220\u9664\u5931\u8d25";
                        } else {
                            str = "Delete failed";
                        }
                    }
                    Toast.makeText(context, str, 1).show();
                }
            };
            if (I18n.sChinese) {
                str4 = "\u5220\u9664";
            } else {
                str4 = "Delete";
            }
            Builder builder4 = builder3.setPositiveButton(str4, anonymousClass5);
            if (I18n.sChinese) {
                str5 = "\u53d6\u6d88";
            } else {
                str5 = "Cancel";
            }
            builder4.setNegativeButton(str5, null).show();
            return;
        }
    }

    static void handleResult(Context context, int i, int i2, Intent intent) {
        String str;
        String str2;
        String str4;
        if (I18n.sChinese) {
            str = "\u5bfc\u5165\u5931\u8d25\uff1a";
        } else {
            str = "Import failed: ";
        }
        if (i == 19780 && i2 == -1 && intent != null && intent.getData() != null) {
            Uri uri = intent.getData();
            try {
                intent = context.getContentResolver().openInputStream(uri);
                if (intent == null) {
                    if (I18n.sChinese) {
                        str2 = "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6";
                    } else {
                        str2 = "Cannot read the selected file";
                    }
                    Toast.makeText(context, str2, 1).show();
                } else {
                    String str3 = install(context, intent);
                    if (str3 == null) {
                        setChoice(context, "custom");
                        if (I18n.sChinese) {
                            str4 = "\u5df2\u5bfc\u5165\u5e76\u9009\u7528\u8be5\u9a71\u52a8\uff0c\u4e0b\u6b21\u542f\u52a8\u6e38\u620f\u751f\u6548";
                        } else {
                            str4 = "Driver imported and selected, takes effect on next game launch";
                        }
                        Toast.makeText(context, str4, 1).show();
                    } else {
                        Toast.makeText(context, new StringBuilder(str).append(str3).toString(), 1).show();
                    }
                }
            } catch (Throwable throwable) {
                try {
                    String str5 = String.valueOf(throwable);
                    Toast.makeText(context, new StringBuilder(str).append(str5).toString(), 1).show();
                } catch (Throwable throwable2) {
                    if (intent != null) {
                        try {
                            intent.close();
                        } catch (Throwable th) {
                        }
                    }
                    throw throwable2;
                }
                if (intent != null) {
                    try {
                        intent.close();
                    } catch (Throwable th) {
                    }
                }
                return;
            }
            if (intent != null) {
                try {
                    intent.close();
                } catch (Throwable th) {
                }
                return;
            }
        }
    }

    static boolean hasCustom(Context context) {
        File file = customDriver(context);
        if (file.isFile() && file.length() > 0L) {
            return true;
        } else {
            return false;
        }
    }

    /* WARNING: 2 jumps could not be structured; exception handler shown outside its try block. The Java below may not match the bytecode exactly; check the Smali. */
    private static String install(Context context, InputStream inputStream) {
        ZipInputStream zipInputStream;
        FileOutputStream fileOutputStream;
        FileOutputStream fileOutputStream2;
        String str3;
        int i3;
        int i6;
        String str2;
        File file = customDriver(context);
        String str = file.getPath();
        File file2 = new File(new StringBuilder().append(str).append(".partial").toString());
        try {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
            bufferedInputStream.mark(4);
            byte[] bArr = new byte[4];
            i6 = 0;
            i3 = i6;
            while (true) {
                if (i3 < 4) {
                    int i2 = bufferedInputStream.read(bArr, i3, 4 - i3);
                    if (i2 >= 0) {
                        i3 += i2;
                        continue;
                    }
                }
                break;
            }
            bufferedInputStream.reset();
            if (i3 == 4 && bArr[i6] == 80) {
                if (bArr[1] == 75) {
                    byte b = bArr[2];
                    if (b == 3 && bArr[3] == 4) {
                        zipInputStream = new ZipInputStream(bufferedInputStream);
                        fileOutputStream = new FileOutputStream(file2);
                    }
                }
            }
            fileOutputStream2 = new FileOutputStream(file2);
        } catch (Throwable throwable3) {
        Lfc:
            try {
                str3 = String.valueOf(throwable3);
            } catch (Throwable throwable4) {
                if (file2.exists()) {
                    file2.delete();
                }
                throw throwable4;
            }
            if (file2.exists()) {
                file2.delete();
            }
            return str3;
        }
        try {
            while (true) {
                ZipEntry zipEntry = zipInputStream.getNextEntry();
                if (zipEntry != null) {
                    if (!zipEntry.isDirectory() && zipEntry.getName().toLowerCase().endsWith(".so")) {
                        copy(zipInputStream, fileOutputStream);
                        i6 = 1;
                    } else {
                        continue;
                    }
                }
                break;
            }
            fileOutputStream.flush();
            if (i6 == 0) {
                if (I18n.sChinese) {
                    str2 = "zip \u91cc\u6ca1\u6709 .so";
                } else {
                    str2 = "no .so inside the zip";
                }
            } else {
            }
        } finally {
            fileOutputStream.close();
            zipInputStream.close();
        }
        try {
        } catch (Throwable th) {
            goto Lfc;
        }
        if (!file2.exists()) {
            return str2;
        } else {
            file2.delete();
            return str2;
        }
    // catch (Throwable) handler
        Throwable throwable2 = <caught exception>;
        try {
            fileOutputStream2.close();
            throw throwable2;
        } catch (Throwable th) {
            goto Lfc;
        }
    }

    private static void pick(Context context) {
        String str2;
        try {
            Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
            intent.addCategory("android.intent.category.OPENABLE");
            intent.setType("*/*");
            ((Activity) context).startActivityForResult(intent, 19780);
        } catch (Throwable throwable) {
            String str = String.valueOf(throwable);
            if (I18n.sChinese) {
                str2 = "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u7ba1\u7406\u5668\uff1a";
            } else {
                str2 = "Cannot open file manager: ";
            }
            StringBuilder stringBuilder = new StringBuilder(str2);
            Toast.makeText(context, stringBuilder.append(str).toString(), 1).show();
            return;
        }
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("mcd_shell", 0);
    }

    static String resolve(Context context, String str) {
        String str2 = choice(context);
        if ("system".equals(str2)) {
            return null;
        } else {
            if ("custom".equals(str2)) {
                File file = customDriver(context);
                if (file.isFile() && file.length() > 0L) {
                    return file.getAbsolutePath();
                }
            }
            return str;
        }
    }

    static void setChoice(Context context, String str) {
        prefs(context).edit().putString("driver_choice", str).apply();
    }

    static void showDialog(Context context) {
        String str;
        String str2;
        String str3;
        String str4;
        int i3;
        int i4;
        String str7;
        String str8;
        String str9;
        String str10;
        String[] strArr = new String[3];
        if (I18n.sChinese) {
            str = "\u7cfb\u7edf GPU \u9a71\u52a8\uff08\u5382\u5546\u81ea\u5e26\uff09";
        } else {
            str = "System GPU driver (vendor)";
        }
        i4 = 0;
        strArr[i4] = str;
        if (I18n.sChinese) {
            str2 = "\u5185\u7f6e\u9a71\u52a8\uff1aTurnip_Gen8_V39";
        } else {
            str2 = "Built-in driver: Turnip_Gen8_V39";
        }
        i3 = 1;
        strArr[i3] = str2;
        if (hasCustom(context)) {
            str3 = "\uff1alibvulkan_freedreno.so";
        } else {
            if (I18n.sChinese) {
                str3 = "\uff08\u5c1a\u672a\u5bfc\u5165\uff09";
            } else {
                str3 = " (not imported yet)";
            }
        }
        if (I18n.sChinese) {
            str4 = "\u7528\u6237\u5bfc\u5165";
        } else {
            str4 = "User import";
        }
        String str5 = str4.concat(str3);
        strArr[2] = str5;
        String[] strArr2 = new String[3];
        strArr2[i4] = "system";
        strArr2[i3] = "builtin";
        strArr2[2] = "custom";
        String str6 = choice(context);
        while (i4 < 3) {
            if (strArr2[i4].equals(str6)) {
                i3 = i4;
            }
            i4++;
        }
        int[] iArr = new int[]{i3};
        Builder builder = new Builder(context);
        if (I18n.sChinese) {
            str7 = "\u81ea\u5b9a\u4e49\u9a71\u52a8";
        } else {
            str7 = "Custom driver";
        }
        builder.setTitle(str7);
        builder.setSingleChoiceItems(strArr, i3, new OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                iArr[0] = i;
            }
        });
        AnonymousClass2 anonymousClass2 = new OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                DriverPicker.m_$$Nest$smpick(context);
            }
        };
        if (I18n.sChinese) {
            str8 = "\u5bfc\u5165\u6587\u4ef6\u2026";
        } else {
            str8 = "Import file\u2026";
        }
        builder.setPositiveButton(str8, anonymousClass2);
        AnonymousClass3 anonymousClass3 = new OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                DriverPicker.m_$$Nest$smdeleteFlow(context);
            }
        };
        if (I18n.sChinese) {
            str9 = "\u5220\u9664";
        } else {
            str9 = "Delete";
        }
        builder.setNeutralButton(str9, anonymousClass3);
        AnonymousClass4 anonymousClass4 = new OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                String str;
                DriverPicker.setChoice(context, strArr2[iArr[0]]);
                Context context = context;
                if (I18n.sChinese) {
                    str = "\u9a71\u52a8\u5df2\u9009\u62e9\uff0c\u4e0b\u6b21\u542f\u52a8\u6e38\u620f\u751f\u6548";
                } else {
                    str = "Driver selected, takes effect on next game launch";
                }
                Toast.makeText(context, str, 1).show();
            }
        };
        if (I18n.sChinese) {
            str10 = "\u4fdd\u5b58";
        } else {
            str10 = "Save";
        }
        builder.setNegativeButton(str10, anonymousClass4);
        builder.show();
    }
}
