namespace sim_collision_core;

import std;

inline fn dist2(x0: i64, y0: i64, x1: i64, y1: i64) -> i64 {
    let dx = x1 - x0;
    let dy = y1 - y0;
    return dx * dx + dy * dy;
}
