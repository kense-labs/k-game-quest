import std;
import game_quest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let deltas: i64[3] = [0, 2, 6];
    for st in 0..3 {
        for di in 0..3 {
            let d = deltas[di];
            var q = game_quest::Quest { status: st, progress: 1, target: 5 };
            let res = game_quest::update_goal(q, d);
            let exp = (st == 1) && (d > 0);
            let exp_p = if 1 + d > 5 { 5 } else { 1 + d };
            let post = if exp {
                res.rc == 0 && res.progress == exp_p && res.completed == (exp_p == 5)
            } else {
                res.rc > 0 && q.progress == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
