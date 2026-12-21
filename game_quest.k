namespace game_quest;

import std;
import .internal.game_quest_core;

struct Quest {
    status:   i64 = 1,
    progress: i64 = 0,
    target:   i64 = 5,
}

struct QuestResult {
    ok:        bool = false,
    rc:        i64  = 0,
    progress:  i64  = 0,
    completed: bool = false,
}

inline fn quest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "quest_not_active"; }
    if rc == 2 { return "invalid_progress_delta"; }
    return "unknown_error";
}

inline fn update_goal(q: Quest&, delta: i64) -> QuestResult {
    if q.status != 1 {
        return QuestResult { ok: false, rc: 1, .. };
    }
    if delta <= 0 || q.target <= 0 {
        return QuestResult { ok: false, rc: 2, .. };
    }
    q.progress = game_quest_core::clamp_goal(q.progress, delta, q.target);
    if q.progress >= q.target {
        q.status = 2;
    }
    return QuestResult { ok: true, rc: 0, progress: q.progress, completed: q.status == 2 };
}
