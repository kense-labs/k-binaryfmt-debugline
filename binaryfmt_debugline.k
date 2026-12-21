namespace binaryfmt_debugline;

import std;
import .internal.binaryfmt_debugline_core;

struct LineTable {
    count:  i64    = 2,
    starts: i64[8] = [100, 120, 0, 0, 0, 0, 0, 0],
    ends:   i64[8] = [110, 130, 0, 0, 0, 0, 0, 0],
    files:  i64[8] = [1, 2, 0, 0, 0, 0, 0, 0],
    lines:  i64[8] = [42, 88, 0, 0, 0, 0, 0, 0],
}

struct LineMatch {
    ok:      bool = false,
    rc:      i64  = 0,
    file_id: i64  = 0,
    line_no: i64  = 0,
}

fn debugline_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative instruction address"; }
    return "no debug line entry covers PC";
}

fn lookup_line(t: const LineTable&, pc: i64) -> LineMatch {
    if !binaryfmt_debugline_core::pc_valid(pc) {
        return LineMatch { ok: false, rc: 1, .. };
    }
    for i in 0..t.count {
        if pc >= t.starts[i] && pc < t.ends[i] {
            return LineMatch { ok: true, rc: 0, file_id: t.files[(i) & 7], line_no: t.lines[(i) & 7] };
        }
    }
    return LineMatch { ok: false, rc: 2, .. };
}
