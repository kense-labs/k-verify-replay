import std;
import verify_replay from "..";

fn main() {
    let ops: i64[2] = [2, 2]; // 0 - 1 - 1 = -2 < 0 => reproduced
    let r = verify_replay::replay_trace(0, 3, ops[..]);
    assert(r.ok && r.final_val == -2 && r.reproduced);

    let bad_ops: i64[2] = [1, 9];
    let e = verify_replay::replay_trace(0, 3, bad_ops[..]);
    assert(!e.ok && e.rc == 2);
    assert(verify_replay::replay_diagnostic(e.rc) == "illegal_trace_action");
    print("E2E OK");
}
