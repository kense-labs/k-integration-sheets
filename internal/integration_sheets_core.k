namespace integration_sheets_core;
import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
// Parse A1 ref like "A1" or "AB12" -> 1-based col & row
inline fn parse_cell(s: const u8[:], col: i64&, row: i64&) -> bool {
    var i: i64 = 0;
    var c: i64 = 0;
    while i < s.len && s[i] >= 65 && s[i] <= 90 {
        c = c * 26 + ((s[i] - 64) as i64);
        if c > 18278 { return false; }
        i += 1;
    }
    if c == 0 || i >= s.len { return false; }
    var r: i64 = 0;
    while i < s.len {
        let ch = s[i];
        if ch < 48 || ch > 57 { return false; }
        r = r * 10 + (ch - 48) as i64;
        if r > 1000000 { return false; }
        i += 1;
    }
    if r <= 0 { return false; }
    col = c;
    row = r;
    return true;
}
