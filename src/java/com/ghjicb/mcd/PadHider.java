package com.ghjicb.mcd;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

final class PadHider {
    private static final String ASSET_LAYOUT = "pad_layout.txt";
    private static final String KEY_HIDDEN = "pad_hidden";
    private static final String PREFS = "mcd_shell";
    private static final String SEPARATOR = ",";
    private final Context context;
    private final SharedPreferences prefs;

    PadHider(Context context) {
        super();
        this.context = context;
        this.prefs = context.getSharedPreferences("mcd_shell", 0);
    }

    static PadLayout defaultLayout(Context context) {
        String str = readAssetLayout(context);
        if (str != null && !str.isEmpty()) {
            return PadLayout.parse(str);
        } else {
            return PadLayout.empty();
        }
    }

    static List hiddenList(Context context) {
        return new PadHider(context).list();
    }

    private Set load() {
        int i2;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        String str = this.prefs.getString("pad_hidden", "");
        if (str != null && !str.isEmpty()) {
            String[] strArr = str.split(",");
            int i = strArr.length;
            i2 = 0;
            while (i2 < i) {
                String str2 = strArr[i2].trim();
                if (!str2.isEmpty()) {
                    linkedHashSet.add(str2);
                }
                i2++;
            }
        }
        return linkedHashSet;
    }

    private static String readAssetLayout(Context context) {
        InputStream inputStream;
        String str;
        if (context != null) {
            try {
                inputStream = context.getAssets().open("pad_layout.txt");
            } catch (IOException th) {
                return null;
            }
            if (inputStream != null) {
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i > 0) {
                            byteArrayOutputStream.write(bArr, 0, i);
                            continue;
                        }
                        break;
                    }
                    str = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8).trim();
                    inputStream.close();
                } catch (IOException th) {
                    return null;
                }
                return str;
            }
        }
        return null;
    }

    private void save(Set set) {
        StringBuilder stringBuilder = new StringBuilder();
        Iterator iterator = set.iterator();
        while (iterator.hasNext()) {
            String str = (String) iterator.next();
            if (str != null && !str.isEmpty()) {
                if (stringBuilder.length() > 0) {
                    stringBuilder.append(',');
                }
                stringBuilder.append(str);
            }
        }
        this.prefs.edit().putString("pad_hidden", stringBuilder.toString()).commit();
    }

    void apply(PadOverlay padOverlay) {
        if (padOverlay != null) {
            padOverlay.setHiddenControls(list());
        }
    }

    void clear() {
        this.prefs.edit().putString("pad_hidden", "").apply();
    }

    boolean isHidden(String str) {
        if (str != null) {
            return load().contains(str);
        } else {
            return false;
        }
    }

    List list() {
        return new ArrayList(load());
    }

    boolean toggle(String str) {
        boolean z;
        if (str != null && !str.isEmpty()) {
            Set set = load();
            if (set.remove(str)) {
                z = false;
            } else {
                set.add(str);
                z = true;
            }
            save(set);
            return z;
        } else {
            return false;
        }
    }
}
