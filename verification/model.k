import std;
import verify_replay from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for init in 0..2 {
        for op0 in 0..4 {
            for op1 in 0..3 {
                let ops: i64[2] = [op0, op1];
                let exp = op0 <= 2 && op1 <= 2;
                let d0 = if op0 == 1 { 1 } else if op0 == 2 { -1 } else { 0 };
                let d1 = if op1 == 1 { 1 } else if op1 == 2 { -1 } else { 0 };
                let fv = init + d0 + d1;
                let rep = fv < 0 || fv > 2;
                let r = verify_replay::replay_trace(init, 2, ops[..]);
                let post = if exp {
                    r.rc == 0 && r.final_val == fv && r.reproduced == rep
                } else {
                    r.rc == 2 && !r.reproduced
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
