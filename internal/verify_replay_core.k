namespace verify_replay_core;

import std;

inline fn apply_op(cur: i64, op: i64) -> i64, bool {
    if op == 0 { return cur, true; }
    if op == 1 { return cur + 1, true; }
    if op == 2 { return cur - 1, true; }
    return cur, false;
}
