package com.ghjicb.mcd;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

final class EnvFile {
    static final String BLOCK_BEGIN = "# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----";
    static final String BLOCK_END = "# ---- end mcd shell settings ----";

    private EnvFile() {
        super();
    }

    static List blockRowsOf(String str) {
        int i3;
        int i4;
        ArrayList arrayList = new ArrayList();
        if (str != null) {
            String[] strArr = str.split("\n", -1);
            int i = strArr.length;
            i4 = 0;
            i3 = i4;
            while (i4 < i) {
                String str2 = strArr[i4].trim();
                if (str2.equals("# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----")) {
                    i3 = 1;
                } else {
                    if (str2.equals("# ---- end mcd shell settings ----")) {
                        i3 = 0;
                    } else {
                        if (i3 != 0 && !str2.isEmpty()) {
                            arrayList.add(str2);
                        }
                    }
                }
                i4++;
            }
        }
        return arrayList;
    }

    static String merge(String str, List list) {
        String str2;
        int i3;
        int i4;
        ArrayList arrayList = new ArrayList();
        if (str != null && !str.isEmpty()) {
            String[] strArr = str.split("\n", -1);
            i4 = 0;
            i3 = i4;
            while (i4 < strArr.length) {
                str2 = strArr[i4];
                boolean z = str2.endsWith("\r");
                if (z) {
                    str2 = str2.substring(0, str2.length() - 1);
                }
                String str3 = str2.trim();
                if (str3.equals("# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----")) {
                    i3 = 1;
                } else {
                    if (str3.equals("# ---- end mcd shell settings ----")) {
                        i3 = 0;
                    } else {
                        if (i3 == 0) {
                            String str4 = str2.trim();
                            if (!str4.startsWith("DM_VK_DRIVER=") && !str4.startsWith("DM_LANG=")) {
                                if (i4 != (strArr.length - 1) || !str2.isEmpty()) {
                                    arrayList.add(str2);
                                }
                            }
                        }
                    }
                }
                i4++;
            }
        }
        StringBuilder stringBuilder = new StringBuilder();
        Iterator iterator = arrayList.iterator();
        while (true) {
            boolean z2 = iterator.hasNext();
            if (z2) {
                stringBuilder.append((String) iterator.next()).append(10);
                continue;
            }
            break;
        }
        stringBuilder.append("# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----\n");
        Iterator iterator2 = list.iterator();
        while (iterator2.hasNext()) {
            stringBuilder.append((String) iterator2.next()).append(10);
        }
        stringBuilder.append("# ---- end mcd shell settings ----\n");
        return stringBuilder.toString();
    }

    static List rowsNaming(String str, String[] strArr) {
        int i3;
        int i4;
        ArrayList arrayList = new ArrayList();
        if (str != null && strArr != null && strArr.length != 0) {
            String[] strArr2 = str.split("\n", -1);
            i4 = 0;
            while (i4 < strArr2.length) {
                String str2 = strArr2[i4].replace("\r", "");
                String str3 = str2.trim();
                if (!str3.isEmpty() && !str3.startsWith("#")) {
                    int i2 = strArr.length;
                    i3 = 0;
                    while (i3 < i2) {
                        String str4 = strArr[i3];
                        if (str4 != null && !str4.isEmpty() && str2.contains(str4)) {
                            arrayList.add(new StringBuilder().append(i4 + 1).append(": ").append(str3).toString());
                        } else {
                            i3++;
                            continue;
                        }
                        break;
                    }
                }
                i4++;
            }
        }
        return arrayList;
    }
}
