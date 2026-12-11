package com.ghjicb.mcd;

import java.util.Locale;

public final class I18n {
    public static final boolean sChinese;

    static {
        boolean z;
        boolean z2;
        z2 = true;
        try {
            String str = Locale.getDefault().getLanguage();
            if (str != null) {
                z = str.startsWith("zh");
            } else {
            }
        } catch (Throwable th) {
            sChinese = z2;
            return;
        }
        if (!z) {
            z2 = false;
        }
        sChinese = z2;
    }

    private I18n() {
        super();
    }
}
