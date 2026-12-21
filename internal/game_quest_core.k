namespace game_quest_core;

import std;

inline fn clamp_goal(cur: i64, delta: i64, target: i64) -> i64 {
    let nxt = cur + delta;
    return if nxt > target { target } else { nxt };
}
