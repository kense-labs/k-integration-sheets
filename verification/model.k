import std;
import integration_sheets from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rngs = ["A1", "A1:B2", "A1:C3", "C3:A1", "A0"];
    let ccnt = [1, 4, 9, -1, -1];
    let caps = [1, 4, 9];
    for ri in 5 {
        for ci in 3 {
            let r = integration_sheets::read_range(rngs[ri], caps[ci], 200, 0);
            let exp = ccnt[ri] > 0 && ccnt[ri] <= caps[ci];
            let post = if exp {
                r.rc == 0 && r.cells == ccnt[ri]
            } else {
                r.rc != 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
