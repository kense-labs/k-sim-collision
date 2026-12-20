import std;
import sim_collision from "..";

fn main() {
    var p = sim_collision::SpherePair { x0: 0, y0: 0, r0: 5, x1: 10, y1: 0, r1: 5 };
    let r = sim_collision::test_overlap(p);
    assert(r.ok && r.overlapping && r.dist_sq == 100);

    var bad = sim_collision::SpherePair { x0: 0, y0: 0, r0: -1, x1: 0, y1: 0, r1: 5 };
    let e = sim_collision::test_overlap(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_collision::collision_diagnostic(e.rc) == "negative_collider_radius");
    assert(sim_collision::collision_diagnostic(0) == "ok");
    assert(sim_collision::collision_diagnostic(1) == "negative_collider_radius");
    assert(sim_collision::collision_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
