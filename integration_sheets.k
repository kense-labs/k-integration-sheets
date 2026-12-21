namespace integration_sheets;
import std;
import .internal.integration_sheets_core;

struct SheetRange {
    ok:              bool = false,
    rc:              i64  = 0,
    rows:            i64  = 0,
    cols:            i64  = 0,
    cells:           i64  = 0,
    retry_after_sec: i64  = 0,
}

fn sheets_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_a1_range_syntax"; }
    if rc == 2 { return "cell_count_exceeds_limit"; }
    if rc == 3 { return "sheets_quota_exceeded_429"; }
    return "unknown_sheets_error";
}

// Range: "A1:C10" or "Sheet1!A1:C10"
fn read_range(a1_range: const u8[:], max_cells: i64, http_status: i64, retry_after: i64) -> SheetRange {
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return SheetRange { ok: false, rc: 3, retry_after_sec: w, .. };
    }
    if max_cells < 1 {
        return SheetRange { ok: false, rc: 2, .. };
    }
    var spec = a1_range;
    for i in a1_range.len {
        if a1_range[i] == 33 { spec = integration_sheets_core::_k_sub(a1_range[..], i + 1, a1_range.len); break; } // strip "Sheet!"
    }
    var colon: i64 = -1;
    for i in spec.len { if spec[i] == 58 { colon = i; break; } }
    var c1: i64 = 0; var r1: i64 = 0;
    var c2: i64 = 0; var r2: i64 = 0;
    if colon < 0 {
        if !integration_sheets_core::parse_cell(spec, c1, r1) {
            return SheetRange { ok: false, rc: 1, .. };
        }
        c2 = c1; r2 = r1;
    } else {
        if !integration_sheets_core::parse_cell(integration_sheets_core::_k_sub(spec, 0, colon), c1, r1) || !integration_sheets_core::parse_cell(integration_sheets_core::_k_sub(spec, colon + 1, spec.len), c2, r2) {
            return SheetRange { ok: false, rc: 1, .. };
        }
        if c2 < c1 || r2 < r1 {
            return SheetRange { ok: false, rc: 1, .. };
        }
    }
    let cols = c2 - c1 + 1;
    let rows = r2 - r1 + 1;
    let cells = cols * rows;
    if cells > max_cells {
        return SheetRange { ok: false, rc: 2, rows: rows, cols: cols, cells: cells, .. };
    }
    return SheetRange { ok: true, rc: 0, rows: rows, cols: cols, cells: cells, retry_after_sec: 0 };
}
