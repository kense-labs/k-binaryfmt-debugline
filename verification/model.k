import std;
import binaryfmt_debugline from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lt = binaryfmt_debugline::LineTable { .. };
    let pcs = [-1, 99, 100, 109, 110, 119, 120, 129, 130];
    for rep in 0..2 {
        for pi in 0..9 {
            let pc = pcs[pi];
            let exp = (pc >= 100 && pc < 110) || (pc >= 120 && pc < 130);
            let want_l = if pc >= 100 && pc < 110 { 42 } else { 88 };
            let r = binaryfmt_debugline::lookup_line(lt, pc);
            let post = if exp { r.rc == 0 && r.line_no == want_l } else { r.rc > 0 && r.line_no == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
