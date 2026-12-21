namespace sim_collision;

import std;
import .internal.sim_collision_core;

struct SpherePair {
    x0: i64 = 0,
    y0: i64 = 0,
    r0: i64 = 5,
    x1: i64 = 8,
    y1: i64 = 0,
    r1: i64 = 5,
}

struct OverlapResult {
    ok:          bool = false,
    rc:          i64  = 0,
    overlapping: bool = false,
    dist_sq:     i64  = 0,
}

inline fn collision_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_collider_radius"; }
    return "unknown_error";
}

inline fn test_overlap(req: SpherePair&) -> OverlapResult {
    if req.r0 < 0 || req.r1 < 0 {
        return OverlapResult { ok: false, rc: 1, .. };
    }
    let dist_sq = sim_collision_core::dist2(req.x0, req.y0, req.x1, req.y1);
    let rsum = req.r0 + req.r1;
    let overlapping = dist_sq <= rsum * rsum;
    return OverlapResult { ok: true, rc: 0, overlapping: overlapping, dist_sq: dist_sq };
}
