package com.ghjicb.mcd;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;

public final class PackState {
    public static final String FILE_NAME = ".mcd_pack_state";
    public static final String STATE_COPYING = "copying";
    public static final String STATE_DONE = "done";
    public static final String STATE_FAILED = "failed";
    public static final String VERSION = "1";
    private final Map values;

    public PackState() {
        super();
        this.values = new LinkedHashMap();
    }

    private static String escape(String str) {
        return str.replace("%", "%25").replace(",", "%2C").replace("\n", "%0A");
    }

    public static PackState of(String str) {
        PackState packState = new PackState();
        packState.put("version", "1");
        packState.put("state", str);
        return packState;
    }

    public static PackState parse(String str) {
        int i4;
        PackState packState = new PackState();
        if (str != null) {
            String[] strArr = str.split("\n");
            int i = strArr.length;
            i4 = 0;
            while (i4 < i) {
                String str2 = strArr[i4].trim();
                if (!str2.isEmpty() && !str2.startsWith("#")) {
                    int i3 = str2.indexOf(61);
                    if (i3 > 0) {
                        packState.values.put(str2.substring(0, i3).trim(), unescape(str2.substring(i3 + 1).trim()));
                    }
                }
                i4++;
            }
        }
        return packState;
    }

    private static String unescape(String str) {
        return str.replace("%0A", "\n").replace("%2C", ",").replace("%25", "%");
    }

    public long bytes() {
        long j;
        try {
            j = Long.parseLong(get("bytes", "0"));
        } catch (NumberFormatException th) {
            return 0L;
        }
        return j;
    }

    public boolean done() {
        if ("done".equals(get("state", "")) && "1".equals(get("version", ""))) {
            return true;
        } else {
            return false;
        }
    }

    public String encode() {
        StringBuilder stringBuilder = new StringBuilder("# mcd shell asset copy state; written by the app, rewritten on every copy attempt\n");
        Iterator iterator = this.values.entrySet().iterator();
        while (iterator.hasNext()) {
            Entry entry = (Entry) iterator.next();
            stringBuilder.append((String) entry.getKey()).append('=').append(escape((String) entry.getValue())).append(10);
        }
        return stringBuilder.toString();
    }

    public List entries() {
        int i2;
        String str = get("entries", "");
        if (str.isEmpty()) {
            return Collections.emptyList();
        } else {
            ArrayList arrayList = new ArrayList();
            String[] strArr = str.split(",");
            int i = strArr.length;
            i2 = 0;
            while (i2 < i) {
                String str2 = unescape(strArr[i2]);
                if (!str2.isEmpty()) {
                    arrayList.add(str2);
                }
                i2++;
            }
            return arrayList;
        }
    }

    public String get(String str, String str2) {
        String str3 = (String) this.values.get(str);
        if (str3 == null) {
            return str2;
        } else {
            return str3;
        }
    }

    public void put(String str, String str2) {
        if (str != null && !str.isEmpty()) {
            Map map = this.values;
            if (str2 == null) {
                str2 = "";
            }
            map.put(str, str2);
        }
    }

    public void remove(String str) {
        this.values.remove(str);
    }

    public void setEntries(List list) {
        StringBuilder stringBuilder = new StringBuilder();
        Iterator iterator = list.iterator();
        while (iterator.hasNext()) {
            String str = (String) iterator.next();
            if (stringBuilder.length() > 0) {
                stringBuilder.append(',');
            }
            stringBuilder.append(escape(str));
        }
        put("entries", stringBuilder.toString());
    }

    public String source() {
        return get("source", "");
    }

    public String state() {
        return get("state", "");
    }

    public String target() {
        return get("target", "");
    }
}
