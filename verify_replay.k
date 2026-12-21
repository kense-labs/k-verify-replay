namespace verify_replay;

import std;
import .internal.verify_replay_core;

struct ReplayOut {
    ok:         bool = false,
    rc:         i64  = 0,
    final_val:  i64  = 0,
    reproduced: bool = false,
}

inline fn replay_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_trace_or_limit"; }
    if rc == 2 { return "illegal_trace_action"; }
    return "unknown_error";
}

inline fn replay_trace(init_val: i64, limit: i64, ops: const i64[:]) -> ReplayOut {
    if limit <= 0 || ops.len == 0 {
        return ReplayOut { ok: false, rc: 1, .. };
    }
    var cur = init_val;
    for i in 0..ops.len {
        let nxt, valid = verify_replay_core::apply_op(cur, ops[i]);
        if !valid {
            return ReplayOut { ok: false, rc: 2, final_val: cur, reproduced: false };
        }
        cur = nxt;
    }
    let reproduced = cur < 0 || cur > limit;
    return ReplayOut { ok: true, rc: 0, final_val: cur, reproduced: reproduced };
}
