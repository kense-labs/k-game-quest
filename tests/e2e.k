import std;
import game_quest from "..";

fn main() {
    var q = game_quest::Quest { status: 1, progress: 2, target: 5 };
    let r = game_quest::update_goal(q, 4);
    assert(r.ok && r.progress == 5 && r.completed && q.status == 2);

    let e = game_quest::update_goal(q, 1);
    assert(!e.ok && e.rc == 1);
    assert(game_quest::quest_diagnostic(e.rc) == "quest_not_active");
    print("E2E OK");
}
