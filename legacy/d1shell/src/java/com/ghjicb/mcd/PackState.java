package com.ghjicb.mcd;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The state of the first-run copy of the game assets into the app's own external directory
 * ({@code /storage/emulated/0/Android/data/<package>/files/}).
 *
 * <p>One small text file ({@link #FILE_NAME}) records whether that copy finished, which top-level entries
 * it produced, and how many bytes they are. The shell reads it on every start: a finished state means the
 * copy is never repeated (RomFS alone is 6.6 GB), a missing or unfinished state means the copy is resumed.
 *
 * <p>Format: {@code key=value}, one per line, {@code #} starts a comment. Values are escaped so a path may
 * contain {@code =} or {@code ,} without breaking the entry list.
 *
 * <p>No Android API is used here: the JVM test drives this class directly.
 */
public final class PackState {

    /** The marker's file name, inside the pack directory. */
    public static final String FILE_NAME = ".mcd_pack_state";

    /** Bumped when the meaning of the marker changes: an older marker then counts as "not done". */
    public static final String VERSION = "1";

    public static final String STATE_COPYING = "copying";
    public static final String STATE_DONE = "done";
    public static final String STATE_FAILED = "failed";

    private final Map<String, String> values = new LinkedHashMap<>();

    public static PackState of(String state) {
        PackState s = new PackState();
        s.put("version", VERSION);
        s.put("state", state);
        return s;
    }

    public String get(String key, String fallback) {
        String v = values.get(key);
        return v == null ? fallback : v;
    }

    public void put(String key, String value) {
        if (key == null || key.isEmpty()) {
            return;
        }
        values.put(key, value == null ? "" : value);
    }

    public void remove(String key) {
        values.remove(key);
    }

    /** True only when the copy finished and the marker is of the version this build writes. */
    public boolean done() {
        return STATE_DONE.equals(get("state", "")) && VERSION.equals(get("version", ""));
    }

    public String state() {
        return get("state", "");
    }

    public String source() {
        return get("source", "");
    }

    public String target() {
        return get("target", "");
    }

    public long bytes() {
        try {
            return Long.parseLong(get("bytes", "0"));
        } catch (NumberFormatException e) {
            return 0L;
        }
    }

    /** The top-level entries the copy produced: what "complete" is checked against. */
    public List<String> entries() {
        String raw = get("entries", "");
        if (raw.isEmpty()) {
            return Collections.emptyList();
        }
        List<String> out = new ArrayList<>();
        for (String token : raw.split(",")) {
            String name = unescape(token);
            if (!name.isEmpty()) {
                out.add(name);
            }
        }
        return out;
    }

    public void setEntries(List<String> names) {
        StringBuilder sb = new StringBuilder();
        for (String name : names) {
            if (sb.length() > 0) {
                sb.append(',');
            }
            sb.append(escape(name));
        }
        put("entries", sb.toString());
    }

    /** The serialised marker, ready to be written to {@link #FILE_NAME}. */
    public String encode() {
        StringBuilder sb = new StringBuilder();
        sb.append("# mcd shell asset copy state; written by the app, rewritten on every copy attempt\n");
        for (Map.Entry<String, String> e : values.entrySet()) {
            sb.append(e.getKey()).append('=').append(escape(e.getValue())).append('\n');
        }
        return sb.toString();
    }

    /** Parses a marker; unknown keys are kept (so a newer build's marker survives a round trip). */
    public static PackState parse(String text) {
        PackState s = new PackState();
        if (text == null) {
            return s;
        }
        for (String line : text.split("\n")) {
            String l = line.trim();
            if (l.isEmpty() || l.startsWith("#")) {
                continue;
            }
            int eq = l.indexOf('=');
            if (eq <= 0) {
                continue;
            }
            s.values.put(l.substring(0, eq).trim(), unescape(l.substring(eq + 1).trim()));
        }
        return s;
    }

    // % and , are the only characters that would break the key=value / a,b,c syntax; paths never contain
    // a newline (Android file names cannot), so nothing else needs escaping.
    private static String escape(String v) {
        return v.replace("%", "%25").replace(",", "%2C").replace("\n", "%0A");
    }

    private static String unescape(String v) {
        return v.replace("%0A", "\n").replace("%2C", ",").replace("%25", "%");
    }
}
