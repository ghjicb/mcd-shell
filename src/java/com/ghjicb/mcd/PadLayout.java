package com.ghjicb.mcd;

import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Map.Entry;

final class PadLayout {
    private static final String HEADER = "v1";
    static final float SCALE_MAX = 3.0f;
    static final float SCALE_MIN = 0.5f;
    static final float SKIN_MAX = 3.0f;
    static final float SKIN_MIN = 0.1f;
    static final float X_MAX = 0.98f;
    static final float X_MIN = 0.02f;
    static final float Y_MAX = 0.96f;
    static final float Y_MIN = 0.04f;
    private final Map items;

    PadLayout() {
        super();
        this.items = new LinkedHashMap();
    }

    static float clamp(float f, float f2, float f3) {
        if (!Float.isNaN(f) && f >= f2) {
            if (f > f3) {
                return f3;
            } else {
                return f;
            }
        } else {
            return f2;
        }
    }

    static PadLayout empty() {
        return new PadLayout();
    }

    private static String fmt(float f) {
        return String.format(Locale.locale_US, "%.4f", new Object[]{Float.valueOf(f)});
    }

    static PadLayout parse(String str) {
        float f6;
        float f4;
        float f5;
        float f7;
        String str4;
        float f8;
        int i8;
        PadLayout padLayout = new PadLayout();
        if (str != null && !str.isEmpty()) {
            String[] strArr = str.split(";");
            int i = strArr.length;
            i8 = 0;
            while (i8 < i) {
                String str2 = strArr[i8].trim();
                if (!str2.isEmpty() && !str2.equals("v1")) {
                    String[] strArr2 = str2.split(",");
                    int i3 = strArr2.length;
                    if (i3 >= 3) {
                        String str3 = strArr2[0].trim();
                        if (!str3.isEmpty()) {
                            try {
                                float f = Float.parseFloat(strArr2[1]);
                                float f2 = Float.parseFloat(strArr2[2]);
                                int i6 = strArr2.length;
                                f4 = 1.0f;
                                if (i6 == 4) {
                                    f5 = Float.parseFloat(strArr2[3]);
                                    f6 = f;
                                    f7 = f5;
                                    str4 = str3;
                                    f8 = f6;
                                } else {
                                    if (strArr2.length >= 5) {
                                        float f3 = Float.parseFloat(strArr2[3]);
                                        f4 = Float.parseFloat(strArr2[4]);
                                        str4 = str3;
                                        f8 = f;
                                        f7 = f3;
                                    } else {
                                        f5 = 0.0f;
                                        float f6 = f;
                                        f7 = f5;
                                        str4 = str3;
                                        f8 = f6;
                                    }
                                }
                                padLayout.put(str4, f8, f2, f7, f4);
                            } catch (NumberFormatException th) {
                            }
                        }
                    }
                }
                i8++;
            }
        }
        return padLayout;
    }

    PadLayout copy() {
        PadLayout padLayout = new PadLayout();
        Iterator iterator = this.items.entrySet().iterator();
        while (iterator.hasNext()) {
            Entry entry = (Entry) iterator.next();
            float[] fArr = (float[]) entry.getValue();
            Map map = padLayout.items;
            String str = (String) entry.getKey();
            float f = fArr[0];
            float f2 = fArr[1];
            float f3 = fArr[2];
            float f4 = fArr[3];
            float[] fArr2 = new float[4];
            fArr2[0] = f;
            fArr2[1] = f2;
            fArr2[2] = f3;
            fArr2[3] = f4;
            map.put(str, fArr2);
        }
        return padLayout;
    }

    String encode() {
        StringBuilder stringBuilder = new StringBuilder("v1");
        Iterator iterator = this.items.entrySet().iterator();
        while (iterator.hasNext()) {
            Entry entry = (Entry) iterator.next();
            float[] fArr = (float[]) entry.getValue();
            StringBuilder stringBuilder2 = stringBuilder.append(';').append((String) entry.getKey());
            stringBuilder2.append(',').append(fmt(fArr[0])).append(',').append(fmt(fArr[1])).append(',').append(fmt(fArr[2])).append(',').append(fmt(fArr[3]));
        }
        return stringBuilder.toString();
    }

    /* renamed from: fx */
    float mfx(String str, float f) {
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            return f;
        } else {
            return fArr[0];
        }
    }

    /* renamed from: fy */
    float mfy(String str, float f) {
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            return f;
        } else {
            return fArr[1];
        }
    }

    float[] get(String str) {
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            return null;
        } else {
            float[] fArr2 = new float[2];
            fArr2[0] = fArr[0];
            fArr2[1] = fArr[1];
            return fArr2;
        }
    }

    boolean has(String str) {
        return this.items.containsKey(str);
    }

    boolean isEmpty() {
        return this.items.isEmpty();
    }

    void put(String str, float f, float f2) {
        float f4;
        float f5;
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            f5 = 0.0f;
            f4 = 1.0f;
        } else {
            float f3 = fArr[2];
            f4 = fArr[3];
            f5 = f3;
        }
        put(str, f, f2, f5, f4);
    }

    void put(String str, float f, float f2, float f3, float f4) {
        float f5;
        float f6;
        float f7;
        Map map = this.items;
        f7 = 0.0f;
        int i = Float.compare(f, f7);
        f6 = -1.0f;
        if (i < 0) {
            f5 = f6;
        } else {
            f5 = clamp(f, 0.019999999552965164f, 0.9800000190734863f);
        }
        if (f2 >= f7) {
            f6 = clamp(f2, 0.03999999910593033f, 0.9599999785423279f);
        }
        int i2 = Float.compare(f3, f7);
        if (i2 > 0) {
            f7 = clamp(f3, 0.5f, 3.0f);
        }
        float f8 = clamp(f4, 0.10000000149011612f, 3.0f);
        float[] fArr = new float[4];
        fArr[0] = f5;
        fArr[1] = f6;
        fArr[2] = f7;
        fArr[3] = f8;
        map.put(str, fArr);
    }

    void putScale(String str, float f) {
        float f4;
        float f5;
        float f6;
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            f5 = -1.0f;
            f6 = f5;
            f4 = 1.0f;
        } else {
            float f2 = fArr[0];
            float f3 = fArr[1];
            f4 = fArr[3];
            f5 = f2;
            f6 = f3;
        }
        put(str, f5, f6, f, f4);
    }

    void putSkin(String str, float f) {
        float f4;
        float f5;
        float f6;
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            f5 = -1.0f;
            f6 = f5;
            f4 = 0.0f;
        } else {
            float f2 = fArr[0];
            float f3 = fArr[1];
            f4 = fArr[2];
            f5 = f2;
            f6 = f3;
        }
        put(str, f5, f6, f4, f);
    }

    float scale(String str) {
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            return 0.0f;
        } else {
            return fArr[2];
        }
    }

    int size() {
        return this.items.size();
    }

    float skinScale(String str) {
        float[] fArr = (float[]) this.items.get(str);
        if (fArr == null) {
            return 1.0f;
        } else {
            return fArr[3];
        }
    }
}
