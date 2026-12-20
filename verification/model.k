import std;
import sim_collision from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let x1s: i64[4] = [0, 8, 10, 12];
    let r0s: i64[2] = [-1, 5];
    for xi in 0..4 {
        for ri in 0..2 {
            let x1 = x1s[xi];
            let r0 = r0s[ri];
            var p = sim_collision::SpherePair { x0: 0, y0: 0, r0: r0, x1: x1, y1: 0, r1: 5 };
            let res = sim_collision::test_overlap(p);
            let exp = r0 >= 0;
            let exp_ov = x1 * x1 <= (r0 + 5) * (r0 + 5);
            let post = if exp {
                res.rc == 0 && res.overlapping == exp_ov
            } else {
                res.rc > 0 && !res.overlapping
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
