import std;
import binaryfmt_debugline from "..";

fn main() {
    let lt = binaryfmt_debugline::LineTable { .. };
    let r = binaryfmt_debugline::lookup_line(lt, 105);
    assert(r.ok && r.file_id == 1 && r.line_no == 42);

    let gap = binaryfmt_debugline::lookup_line(lt, 110); // exclusive end
    assert(!gap.ok && gap.rc == 2);
    assert(binaryfmt_debugline::debugline_diagnostic(gap.rc) == "no debug line entry covers PC");
    let e1 = binaryfmt_debugline::lookup_line(lt, -1);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
