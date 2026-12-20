import std;
import game_quest from "..";

fn main() {
    var q = game_quest::Quest { status: 1, progress: 2, target: 5 };
    let r = game_quest::update_goal(q, 4);
    assert(r.ok && r.progress == 5 && r.completed && q.status == 2);

    let e = game_quest::update_goal(q, 1);
    assert(!e.ok && e.rc == 1);
    assert(game_quest::quest_diagnostic(e.rc) == "quest_not_active");
    assert(game_quest::quest_diagnostic(0) == "ok");
    assert(game_quest::quest_diagnostic(1) == "quest_not_active");
    assert(game_quest::quest_diagnostic(2) == "invalid_progress_delta");
    assert(game_quest::quest_diagnostic(99) == "unknown_error");
    var cov_sp_1 = game_quest::Quest { status: 1, progress: 2, target: 5 };
    let cov_r_1 = game_quest::update_goal(cov_sp_1, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
