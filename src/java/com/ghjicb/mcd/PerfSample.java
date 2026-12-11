package com.ghjicb.mcd;

final class PerfSample {

    private PerfSample() {
        super();
    }

    static double fps(long[] jArr, long[] jArr2) {
        if (jArr2 != null) {
            int i2 = jArr2.length;
            if (i2 >= 4 && jArr != null && jArr.length >= 4) {
                long j = jArr2[2] - jArr[2];
                long j2 = jArr2[3] - jArr[3];
                if (j > 0L && j2 > 0L) {
                    return ((double) j2 * 1000000000.0) / (double) j;
                }
            }
        }
        return 0.0;
    }

    static String label(double d) {
        if (d <= 0L) {
            return "-- fps";
        } else {
            long j = Math.round(d);
            return new StringBuilder().append(j).append(" fps").toString();
        }
    }

    static double refreshHz(long[] jArr) {
        if (jArr != null && jArr.length >= 5) {
            long j = jArr[4];
            if (j > 0L) {
                return 1000000000.0 / (double) j;
            }
        }
        return 0.0;
    }
}
