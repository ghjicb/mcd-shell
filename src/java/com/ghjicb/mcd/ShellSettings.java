package com.ghjicb.mcd;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.List;

final class ShellSettings {
    private static final String BLOCK_BEGIN = "# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----";
    private static final String BLOCK_END = "# ---- end mcd shell settings ----";
    static final String[] FPS_LABELS = null;
    static final int[] FPS_STEPS = null;
    private static final String K_CONTROLLER_INPUT = "controller_input";
    private static final String K_FPS = "fps_pin";
    private static final String K_FPS_OVERLAY = "fps_overlay";
    private static final String K_OPMODE = "opmode";
    private static final String K_PAD_ALPHA = "pad_alpha";
    private static final String K_PAD_LAYOUT = "pad_layout";
    private static final String K_PAD_SHOWN = "pad_shown";
    private static final String K_PLAYER_NAME = "player_name";
    private static final String K_RUMBLE = "rumble";
    private static final String K_TOUCH_TRACE = "touch_trace";
    private static final String PREFS = "mcd_shell";
    private static final String TAG = "McdSettings";
    private boolean controllerInput;
    private int fpsEffective;
    private boolean fpsOverlay;
    private int fpsPin;
    private int opMode;
    private int padAlpha;
    private PadLayout padLayout;
    private boolean padShown;
    private String playerName;
    private final SharedPreferences prefs;
    private boolean rumble;
    private boolean touchTrace;
    private String vkDriver;

    static {
        String str;
        String str2;
        FPS_STEPS = new int[]{0, 120, 60, 30};
        String[] strArr = new String[4];
        if (I18n.sChinese) {
            str = "\u81ea\u52a8";
        } else {
            str = "Auto";
        }
        strArr[0] = str;
        if (I18n.sChinese) {
            str2 = "120 \u5b9e\u9a8c";
        } else {
            str2 = "120 experimental";
        }
        strArr[1] = str2;
        strArr[2] = "60";
        strArr[3] = "30";
        FPS_LABELS = strArr;
    }

    ShellSettings(Context context) {
        int i5;
        String str;
        super();
        this.fpsEffective = -1;
        SharedPreferences sharedPreferences = context.getSharedPreferences("mcd_shell", 0);
        this.prefs = sharedPreferences;
        this.fpsPin = normalizePin(sharedPreferences.getInt("fps_pin", 0));
        if (sharedPreferences.getInt("opmode", 1) != 0) {
            i5 = 1;
        } else {
            i5 = 0;
        }
        this.opMode = i5;
        this.fpsOverlay = sharedPreferences.getBoolean("fps_overlay", false);
        this.rumble = sharedPreferences.getBoolean("rumble", false);
        str = sharedPreferences.getString("pad_layout", null);
        if (str == null) {
            str = readBuiltinLayout(context);
        }
        this.padLayout = PadLayout.parse(str);
        this.padAlpha = Math.max(0, Math.min(255, sharedPreferences.getInt("pad_alpha", 153)));
        this.padShown = sharedPreferences.getBoolean("pad_shown", true);
        this.controllerInput = sharedPreferences.getBoolean("controller_input", true);
        this.touchTrace = sharedPreferences.getBoolean("touch_trace", true);
        this.playerName = sharedPreferences.getString("player_name", "player");
    }

    private void appendPlayerName(List list) {
        String str = this.playerName;
        if (str != null && !str.isEmpty()) {
            list.add(new StringBuilder("DM_NICK=").append(str).toString());
            return;
        } else {
            return;
        }
    }

    private List blockRows() {
        List list = HostEnv.rows(this.fpsPin, null);
        String str = this.vkDriver;
        if (str != null && !str.isEmpty()) {
            list.add(new StringBuilder("DM_VK_DRIVER=").append(str).toString());
        }
        list.add(new StringBuilder("DM_LANG=").append(GameLang.code()).toString());
        appendPlayerName(list);
        return list;
    }

    /* WARNING: 3 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private static void copy(File file, File file2) throws IOException {
        FileOutputStream fileOutputStream;
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            fileOutputStream = new FileOutputStream(file2);
        } catch (Throwable throwable3) {
        L2a:
            try {
                fileInputStream.close();
            } catch (Throwable throwable4) {
                throwable3.addSuppressed(throwable4);
            }
            throw throwable3;
        }
        try {
            byte[] bArr = new byte[65536];
            while (true) {
                int i2 = fileInputStream.read(bArr);
                if (i2 > 0) {
                    fileOutputStream.write(bArr, 0, i2);
                    continue;
                }
            }
        } catch (Throwable throwable) {
            try {
                fileOutputStream.close();
            } catch (Throwable throwable2) {
                try {
                L29:
                    throwable.addSuppressed(throwable2);
                    throw throwable;
                } catch (Throwable th) {
                    goto L2a;
                }
            }
            goto L29;
        }
        try {
            fileOutputStream.close();
        } catch (Throwable th) {
            goto L2a;
        }
        fileInputStream.close();
    }

    static int normalizePin(int i) {
        return HostEnv.normalizePin(i);
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private static String readBuiltinLayout(Context context) {
        InputStream inputStream;
        boolean z;
        String str;
        if (context == null) {
            return null;
        } else {
            try {
                inputStream = context.getAssets().open("pad_layout.txt");
            } catch (Throwable throwable3) {
                Log.w("McdSettings", "no baked-in pad_layout.txt: using the built-in table", throwable3);
                return null;
            }
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[4096];
                while (true) {
                    int i2 = inputStream.read(bArr);
                    if (i2 > 0) {
                        byteArrayOutputStream.write(bArr, 0, i2);
                        continue;
                    }
                    break;
                }
                str = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8).trim();
                z = str.isEmpty();
            } catch (Throwable throwable) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable throwable2) {
                        try {
                            throwable.addSuppressed(throwable2);
                        L49:
                            throw throwable;
                        } catch (Throwable th) {
                            Log.w("McdSettings", "no baked-in pad_layout.txt: using the built-in table", throwable3);
                            return null;
                        }
                    }
                }
                goto L49;
            }
            if (z) {
                str = null;
            }
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th) {
                    Log.w("McdSettings", "no baked-in pad_layout.txt: using the built-in table", throwable3);
                    return null;
                }
            }
            return str;
        }
    }

    boolean controllerInput() {
        return this.controllerInput;
    }

    String describe() {
        int i2;
        String str2;
        StringBuilder stringBuilder = new StringBuilder();
        String[] strArr = envRows();
        int i = strArr.length;
        i2 = 0;
        while (i2 < i) {
            String str = strArr[i2];
            if (stringBuilder.length() > 0) {
                stringBuilder.append(' ');
            }
            stringBuilder.append(str);
            i2++;
        }
        if (stringBuilder.length() == 0) {
            if (I18n.sChinese) {
                str2 = "\uff08\u5168\u90e8\u9ed8\u8ba4\uff09";
            } else {
                str2 = " (all default)";
            }
            return str2;
        } else {
            return stringBuilder.toString();
        }
    }

    String[] envRows() {
        List list = HostEnv.rows(this.fpsPin, this.vkDriver);
        appendPlayerName(list);
        return (String[]) list.toArray(new String[0]);
    }

    int fpsEffective() {
        return this.fpsEffective;
    }

    String fpsEffectiveLabel() {
        String str;
        String str2;
        int i = this.fpsEffective;
        if (i < 0) {
            if (I18n.sChinese) {
                str = "\u672a\u77e5";
            } else {
                str = "Unknown";
            }
            return str;
        } else {
            if (i == 0) {
                if (I18n.sChinese) {
                    str2 = "\u81ea\u9002\u5e94\uff0860 \u6863\u5730\u677f\uff09";
                } else {
                    str2 = "Auto (60 tier floor)";
                }
                return str2;
            } else {
                return new StringBuilder().append(i).append(" fps").toString();
            }
        }
    }

    int fpsIndex() {
        int i2;
        i2 = 0;
        while (true) {
            int[] iArr = FPS_STEPS;
            if (i2 < iArr.length) {
                if (iArr[i2] == this.fpsPin) {
                    break;
                } else {
                    i2++;
                    continue;
                }
            } else {
                return 0;
            }
        }
        return i2;
    }

    boolean fpsOverlay() {
        return this.fpsOverlay;
    }

    int fpsPin() {
        return this.fpsPin;
    }

    boolean hasFpsChoice() {
        return this.prefs.contains("fps_pin");
    }

    String layoutLabel() {
        String str;
        String str2;
        String str3;
        int i = this.padLayout.size();
        if (i == 0) {
            if (I18n.sChinese) {
                str = "\u9ed8\u8ba4\u5e03\u5c40";
            } else {
                str = "Default layout";
            }
            return str;
        } else {
            if (I18n.sChinese) {
                str2 = "\u5df2\u81ea\u5b9a\u4e49 ";
            } else {
                str2 = "Customized ";
            }
            StringBuilder stringBuilder = new StringBuilder(str2);
            StringBuilder stringBuilder2 = stringBuilder.append(i);
            if (I18n.sChinese) {
                str3 = " \u4e2a\u6309\u952e";
            } else {
                str3 = " keys";
            }
            return stringBuilder2.append(str3).toString();
        }
    }

    int opMode() {
        return this.opMode;
    }

    int padAlpha() {
        return this.padAlpha;
    }

    PadLayout padLayout() {
        return this.padLayout;
    }

    boolean padShown() {
        return this.padShown;
    }

    String playerName() {
        return this.playerName;
    }

    boolean rumble() {
        return this.rumble;
    }

    void setControllerInput(boolean z) {
        this.controllerInput = z;
        this.prefs.edit().putBoolean("controller_input", z).apply();
    }

    void setFpsEffective(int i) {
        if (i < 0) {
            i = -1;
        }
        this.fpsEffective = i;
    }

    void setFpsOverlay(boolean z) {
        this.fpsOverlay = z;
        this.prefs.edit().putBoolean("fps_overlay", z).apply();
    }

    void setFpsPin(int i) {
        this.fpsPin = normalizePin(i);
        this.prefs.edit().putInt("fps_pin", this.fpsPin).apply();
    }

    void setOpMode(int i) {
        int i2;
        if (i != 0) {
            i2 = 1;
        } else {
            i2 = 0;
        }
        this.opMode = i2;
        this.prefs.edit().putInt("opmode", this.opMode).apply();
    }

    void setPadAlpha(int i) {
        int i2 = Math.max(0, Math.min(255, i));
        if (i2 == this.padAlpha) {
            return;
        } else {
            this.padAlpha = i2;
            this.prefs.edit().putInt("pad_alpha", i2).apply();
            return;
        }
    }

    void setPadLayout(PadLayout padLayout) {
        PadLayout padLayout2;
        if (padLayout == null) {
            padLayout2 = PadLayout.empty();
        } else {
            padLayout2 = padLayout.copy();
        }
        this.padLayout = padLayout2;
        this.prefs.edit().putString("pad_layout", this.padLayout.encode()).apply();
    }

    void setPadShown(boolean z) {
        this.padShown = z;
        this.prefs.edit().putBoolean("pad_shown", z).apply();
    }

    void setPlayerName(String str) {
        String str3;
        if (str == null) {
            str3 = "";
        } else {
            String str2 = str.trim();
            str3 = str2.replace("\n", " ").replace("\r", " ").trim();
            int i3 = str3.length();
            if (i3 > 16) {
                str3 = str3.substring(0, 16);
            }
        }
        this.playerName = str3;
        this.prefs.edit().putString("player_name", str3).apply();
    }

    void setRumble(boolean z) {
        this.rumble = z;
        this.prefs.edit().putBoolean("rumble", z).apply();
    }

    void setTouchTrace(boolean z) {
        this.touchTrace = z;
        this.prefs.edit().putBoolean("touch_trace", z).apply();
    }

    void setVkDriverPath(String str) {
        if (str == null || str.isEmpty()) {
            str = null;
        }
        this.vkDriver = str;
    }

    boolean touchTrace() {
        return this.touchTrace;
    }

    String vkDriverPath() {
        return this.vkDriver;
    }

    /* WARNING: 4 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    void writeEnvFile(File file) {
        int i4;
        byte[] bArr;
        FileInputStream fileInputStream;
        String str5;
        File file4;
        FileOutputStream fileOutputStream;
        String str4;
        FileOutputStream fileOutputStream2;
        int i8;
        String str2;
        if (file != null && file.isDirectory()) {
            File file2 = new File(file, "env.txt");
            try {
                long j = file2.length();
                if (j > 1048576L) {
                    String str = String.valueOf(file2);
                    Log.w("McdSettings", new StringBuilder("env.txt is larger than 1 MiB, leaving it alone: ").append(str).toString());
                    return;
                } else {
                    if (file2.isFile()) {
                        i4 = (int) Math.min(file2.length(), 1048576L);
                        bArr = new byte[i4];
                        fileInputStream = new FileInputStream(file2);
                    } else {
                    }
                }
            } catch (IOException throwable8) {
                str5 = String.valueOf(file2);
                Log.w("McdSettings", new StringBuilder("cannot read ").append(str5).toString(), throwable8);
                return;
            }
            i8 = 0;
            while (i8 < i4) {
                int i6 = i4 - i8;
                try {
                    int i7 = fileInputStream.read(bArr, i8, i6);
                    if (i7 > 0) {
                        i8 += i7;
                    }
                    break;
                } catch (Throwable throwable) {
                L62:
                    try {
                        fileInputStream.close();
                    } catch (Throwable throwable2) {
                        try {
                            throwable.addSuppressed(throwable2);
                        L6b:
                            throw throwable;
                        } catch (IOException th) {
                            str5 = String.valueOf(file2);
                            Log.w("McdSettings", new StringBuilder("cannot read ").append(str5).toString(), throwable8);
                            return;
                        }
                    }
                    goto L6b;
                }
            }
            try {
                str2 = new String(bArr, 0, i8, StandardCharsets.UTF_8);
            } catch (Throwable th) {
                goto L62;
            }
            try {
                fileInputStream.close();
            } catch (IOException th) {
                String str5 = String.valueOf(file2);
                Log.w("McdSettings", new StringBuilder("cannot read ").append(str5).toString(), throwable8);
                return;
            }
            String str3 = EnvFile.merge(str2, blockRows());
            try {
                if (file2.isFile()) {
                    File file3 = new File(file, "env.txt.shellbak");
                    if (!file3.isFile()) {
                        copy(file2, file3);
                    }
                }
                file4 = new File(file, "env.txt.new");
                fileOutputStream = new FileOutputStream(file4);
            } catch (IOException throwable7) {
                str4 = String.valueOf(file2);
                Log.w("McdSettings", new StringBuilder("cannot write ").append(str4).toString(), throwable7);
                return;
            }
            try {
                fileOutputStream.write(str3.getBytes(StandardCharsets.UTF_8));
            } catch (Throwable throwable5) {
                try {
                    fileOutputStream.close();
                } catch (Throwable throwable6) {
                    try {
                        throwable5.addSuppressed(throwable6);
                    Ld2:
                        throw throwable5;
                    } catch (IOException th) {
                        str4 = String.valueOf(file2);
                        Log.w("McdSettings", new StringBuilder("cannot write ").append(str4).toString(), throwable7);
                        return;
                    }
                }
                goto Ld2;
            }
            try {
                fileOutputStream.close();
                if (!file4.renameTo(file2)) {
                    fileOutputStream2 = new FileOutputStream(file2);
                } else {
                }
            } catch (IOException th) {
                str4 = String.valueOf(file2);
                Log.w("McdSettings", new StringBuilder("cannot write ").append(str4).toString(), throwable7);
                return;
            }
            try {
                fileOutputStream2.write(str3.getBytes(StandardCharsets.UTF_8));
            } catch (Throwable throwable3) {
                try {
                    fileOutputStream2.close();
                } catch (Throwable throwable4) {
                    try {
                    Lc8:
                        throwable3.addSuppressed(throwable4);
                        throw throwable3;
                    } catch (IOException th) {
                        str4 = String.valueOf(file2);
                        Log.w("McdSettings", new StringBuilder("cannot write ").append(str4).toString(), throwable7);
                        return;
                    }
                }
                goto Lc8;
            }
            try {
                fileOutputStream2.close();
                file4.delete();
            } catch (IOException th) {
                String str4 = String.valueOf(file2);
                Log.w("McdSettings", new StringBuilder("cannot write ").append(str4).toString(), throwable7);
                return;
            }
            return;
        }
    }
}
