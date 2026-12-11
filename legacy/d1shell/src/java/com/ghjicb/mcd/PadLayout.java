package com.ghjicb.mcd;

import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;

/**
 * The player's own gamepad layout: for each control the editor touched, where its centre sits as a fraction of
 * the window (the unit {@code PadOverlay.CTLS} already uses), how big its touch area is (a multiplier of the
 * control's default width), and how big its skin picture is drawn.
 *
 * <p>Controls the player never touched are <b>not</b> in the map: {@code PadOverlay} keeps its built-in table
 * for them, so a layout saved by an older build still follows later changes to the default table instead of
 * pinning stale numbers.
 *
 * <p>Stored as one string in {@code SharedPreferences "mcd_shell"} under {@code pad_layout}; the format is
 * plain text on purpose (no JSON dependency, so this file compiles and runs on the desktop JVM):
 * {@code v1;name,fx,fy,scale,skinScale;...}. Parsing is tolerant — a bad token is skipped, a missing key means
 * "default", extra columns left by an older build are ignored, and values are clamped to what the editor can
 * produce.
 */
final class PadLayout {

    /** What the editor is allowed to make: positions within the window. */
    static final float X_MIN = 0.02f, X_MAX = 0.98f;
    static final float Y_MIN = 0.04f, Y_MAX = 0.96f;
    /** The control's touch size, 50 %-300 % of the table's own. */
    static final float SCALE_MIN = 0.50f, SCALE_MAX = 3.00f;
    /** The skin's own drawn size, 10 %-300 %, never touches the hit area. */
    static final float SKIN_MIN = 0.10f, SKIN_MAX = 3.00f;

    private static final String HEADER = "v1";

    /** name -> {fx, fy, scale, skinScale}; LinkedHashMap so the encoded text is stable (diffable in a bug report). */
    private final Map<String, float[]> items = new LinkedHashMap<>();

    static PadLayout empty() {
        return new PadLayout();
    }

    /** Copy: the editor's draft must not write through to the saved one. */
    PadLayout copy() {
        PadLayout out = new PadLayout();
        for (Map.Entry<String, float[]> e : items.entrySet()) {
            float[] v = e.getValue();
            out.items.put(e.getKey(), new float[]{v[0], v[1], v[2], v[3]});
        }
        return out;
    }

    boolean isEmpty() {
        return items.isEmpty();
    }

    int size() {
        return items.size();
    }

    boolean has(String name) {
        return items.containsKey(name);
    }

    /** The saved entry {fx, fy}, or null when the control still uses the built-in table. */
    float[] get(String name) {
        float[] v = items.get(name);
        return v == null ? null : new float[]{v[0], v[1]};
    }

    float fx(String name, float def) {
        float[] v = items.get(name);
        return v == null ? def : v[0];
    }

    float fy(String name, float def) {
        float[] v = items.get(name);
        return v == null ? def : v[1];
    }

    /** The touch size, or 0 when the player never set one (applyLayout reads 0 as "the table's own"). */
    float scale(String name) {
        float[] v = items.get(name);
        return v == null ? 0f : v[2];
    }

    float skinScale(String name) {
        float[] v = items.get(name);
        return v == null ? 1f : v[3];
    }

    /** Save one control's centre, keeping its size and skin. A -1 sentinel keeps the table's own place. */
    void put(String name, float fx, float fy) {
        float[] old = items.get(name);
        put(name, fx, fy, old == null ? 0f : old[2], old == null ? 1f : old[3]);
    }

    /** Save the touch size, keeping position and skin. */
    void putScale(String name, float scale) {
        float[] old = items.get(name);
        put(name, old == null ? -1f : old[0], old == null ? -1f : old[1], scale, old == null ? 1f : old[3]);
    }

    /** Save the skin size, keeping position and touch size. */
    void putSkin(String name, float skinScale) {
        float[] old = items.get(name);
        put(name, old == null ? -1f : old[0], old == null ? -1f : old[1], old == null ? 0f : old[2], skinScale);
    }

    void put(String name, float fx, float fy, float scale, float skinScale) {
        items.put(name, new float[]{
                fx < 0f ? -1f : clamp(fx, X_MIN, X_MAX),
                fy < 0f ? -1f : clamp(fy, Y_MIN, Y_MAX),
                scale <= 0f ? 0f : clamp(scale, SCALE_MIN, SCALE_MAX),   // 0 = "never sized": keeps the table's own
                clamp(skinScale, SKIN_MIN, SKIN_MAX)});
    }

    static float clamp(float v, float lo, float hi) {
        if (Float.isNaN(v)) return lo;
        if (v < lo) return lo;
        if (v > hi) return hi;
        return v;
    }

    /** One line, locale-stable (the host and the tests both read it back). */
    String encode() {
        StringBuilder sb = new StringBuilder(HEADER);
        for (Map.Entry<String, float[]> e : items.entrySet()) {
            float[] v = e.getValue();
            sb.append(';').append(e.getKey()).append(',')
                    .append(fmt(v[0])).append(',').append(fmt(v[1])).append(',')
                    .append(fmt(v[2])).append(',').append(fmt(v[3]));
        }
        return sb.toString();
    }

    private static String fmt(float v) {
        return String.format(Locale.US, "%.4f", v);
    }

    /** Never throws: anything unreadable yields the entries that could be read (empty at worst). Tolerates the
     *  older 3-column (position only) and 6/7-column tokens. */
    static PadLayout parse(String text) {
        PadLayout out = new PadLayout();
        if (text == null || text.isEmpty()) return out;
        for (String token : text.split(";")) {
            String t = token.trim();
            if (t.isEmpty() || t.equals(HEADER)) continue;
            String[] parts = t.split(",");
            if (parts.length < 3) continue;
            String name = parts[0].trim();
            if (name.isEmpty()) continue;
            try {
                float fx = Float.parseFloat(parts[1]);
                float fy = Float.parseFloat(parts[2]);
                // Current format: name,fx,fy,scale,skinScale (5 columns). Older: 3 columns (position only),
                // 4 columns (position + one size), or 6/7 columns (the old per-page flags). Read what is there.
                float scale = 0f, skin = 1f;
                if (parts.length == 4) {
                    // ambiguous 4th column from an older build: treat it as the touch size
                    scale = Float.parseFloat(parts[3]);
                } else if (parts.length >= 5) {
                    scale = Float.parseFloat(parts[3]);
                    skin = Float.parseFloat(parts[4]);
                }
                out.put(name, fx, fy, scale, skin);
            } catch (NumberFormatException ignored) {
                // a corrupt token: keep the rest
            }
        }
        return out;
    }
}
