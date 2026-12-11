package com.ghjicb.mcd;

import java.util.ArrayList;
import java.util.List;

final class HostEnv {

    private HostEnv() {
        super();
    }

    static int normalizePin(int i) {
        if (i != 120 && i != 60 && i != 30) {
            i = 0;
        }
        return i;
    }

    static List rows(int i, String str) {
        ArrayList arrayList = new ArrayList();
        int i2 = normalizePin(i);
        if (i2 > 0) {
            arrayList.add(new StringBuilder("DM_FPS_PIN=").append(i2).toString());
        }
        if (i2 == 120) {
            arrayList.add("DM_FPS_ALLOW_120=1");
            arrayList.add("DM_PRESENT_HZ=120");
            arrayList.add("DM_VSYNC_HZ=120");
        }
        if (str != null && !str.isEmpty()) {
            arrayList.add(new StringBuilder("DM_VK_DRIVER=").append(str).toString());
        }
        arrayList.add("DM_NVN_CPU_TEX2D_FIRST_USE=1");
        arrayList.add("DM_VK_MT_REPLAY=1");
        return arrayList;
    }
}
