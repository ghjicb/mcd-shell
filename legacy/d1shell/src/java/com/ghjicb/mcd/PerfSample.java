package com.ghjicb.mcd;

/**
 * The frame rate the readout shows, worked out from two {@code Native.perfSample()} reads.
 *
 * <p>The host fills five longs (HOST_PLAN.md §5.2): {@code [game frames, interpolated frames, cumulative
 * interval ns, interval count, display refresh ns]}. Two of them give the answer directly — how many frame
 * intervals were counted between the reads, and how long they added up to — and that is the number the
 * player means by "fps": the host's own present cadence, interpolated frames included. The first two longs
 * are absolute frame counters and are not usable that way (a dropped frame is missing on both sides).
 *
 * <p>Pure arithmetic, no Android imports: the vectors in the task report run on the desktop JVM.
 */
final class PerfSample {

    private PerfSample() {
    }

    /**
     * @param prev the earlier sample (length 5), or null on the first read
     * @param now  the later sample (length 5)
     * @return the frame rate over the interval, 0 when it cannot be worked out yet
     */
    static double fps(long[] prev, long[] now) {
        if (now == null || now.length < 4) return 0;
        if (prev == null || prev.length < 4) return 0;
        long dNs = now[2] - prev[2];
        long dCount = now[3] - prev[3];
        if (dNs <= 0 || dCount <= 0) return 0;
        return dCount * 1e9 / dNs;
    }

    /** The refresh rate the host reports (the panel's hint when the game sits on a cap), 0 if unknown. */
    static double refreshHz(long[] now) {
        if (now == null || now.length < 5 || now[4] <= 0) return 0;
        return 1e9 / now[4];
    }

    /** What the corner shows: whole fps, or "--" before the second sample / on an old host. */
    static String label(double fps) {
        if (!(fps > 0)) return "-- fps";   // NaN (a host that reported nonsense) shows as nothing, not "0 fps"
        return Math.round(fps) + " fps";
    }
}
