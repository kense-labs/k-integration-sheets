import std;
import integration_sheets from "..";

fn main() {
    // 01: parse Sheet1!A1:C10 (30 cells) & single cell Z5
    let r1 = integration_sheets::read_range("Sheet1!A1:C10", 30, 200, 0);
    assert(r1.ok && r1.cols == 3 && r1.rows == 10 && r1.cells == 30);
    let r2 = integration_sheets::read_range("Z5", 10, 200, 0);
    assert(r2.ok && r2.cols == 1 && r2.rows == 1 && r2.cells == 1);

    // 02: diagnostics for cell limit exceeded, inverted range, 429 quota
    let e1 = integration_sheets::read_range("A1:C10", 29, 200, 0);
    assert(!e1.ok && e1.rc == 2 && integration_sheets::sheets_diagnostic(e1.rc) == "cell_count_exceeds_limit");
    let e2 = integration_sheets::read_range("C10:A1", 100, 200, 0);
    assert(!e2.ok && e2.rc == 1 && integration_sheets::sheets_diagnostic(e2.rc) == "invalid_a1_range_syntax");
    let e3 = integration_sheets::read_range("A1:B2", 10, 429, 30);
    assert(!e3.ok && e3.rc == 3 && e3.retry_after_sec == 30 && integration_sheets::sheets_diagnostic(e3.rc) == "sheets_quota_exceeded_429");

    // 03: multi-letter column AA1:AB2 (4 cells)
    let r3 = integration_sheets::read_range("AA1:AB2", 4, 200, 0);
    assert(r3.ok && r3.cols == 2 && r3.rows == 2 && r3.cells == 4);
    // diagnostic coverage
    assert(integration_sheets::sheets_diagnostic(0) == "ok");
    assert(integration_sheets::sheets_diagnostic(1) == "invalid_a1_range_syntax");
    assert(integration_sheets::sheets_diagnostic(2) == "cell_count_exceeds_limit");
    assert(integration_sheets::sheets_diagnostic(3) == "sheets_quota_exceeded_429");
    assert(integration_sheets::sheets_diagnostic(99) == "unknown_sheets_error");
    assert(integration_sheets::sheets_diagnostic(-1) == "unknown_sheets_error");
    // edge coverage
    let e4 = integration_sheets::read_range("A1", 0, 200, 0);
    assert(!e4.ok && e4.rc == 2);
    let e5 = integration_sheets::read_range("1A", 10, 200, 0);
    assert(!e5.ok && e5.rc == 1);
    let e6 = integration_sheets::read_range("A1:1B", 10, 200, 0);
    assert(!e6.ok && e6.rc == 1);
    print("E2E OK");
}
