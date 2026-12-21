namespace font_bidi;

import std;
import .internal.font_bidi_core;

struct BidiResult {
    ok:       bool     = false,
    rc:       i64      = 0,
    reversed: bool     = false,
    out_len:  i64      = 0,
    visual:   u8[..63] = "",
}

inline fn bidi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_bidi_level_or_length"; }
    return "unknown_error";
}

inline fn reorder_runs(logical: const u8[:], level: i64) -> BidiResult {
    if level < 0 || level > 125 || logical.len > 63 {
        return BidiResult { ok: false, rc: 1, .. };
    }
    var buf: u8[>..] = [];
    if font_bidi_core::is_rtl_level(level) {
        var i = logical.len - 1;
        while i >= 0 {
            buf.push(logical[i]);
            i -= 1;
        }
        var res = BidiResult { ok: true, rc: 0, reversed: true, out_len: buf.len, .. };
        res.visual = buf[..];
        return res;
    }
    buf.append(logical);
    var res = BidiResult { ok: true, rc: 0, reversed: false, out_len: buf.len, .. };
    res.visual = buf[..];
    return res;
}
