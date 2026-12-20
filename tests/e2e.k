import std;
import opt_routing from "..";

fn main() {
    // 0->1 (2), 1->2 (3), 0->2 (10) -> shortest 0->2 is 5 via 2 hops
    let g = [0, 2, 10, 0, 0, 3, 0, 0, 0];
    let r = opt_routing::plan_routes(g[..], 3, 0, 2);
    assert(r.ok && r.distance == 5 && r.hops == 2);

    let dis = [0, 0, 0, 0];
    let bad = opt_routing::plan_routes(dis[..], 2, 0, 1);
    assert(!bad.ok && bad.rc == 3);
    assert(opt_routing::routing_diagnostic(bad.rc) == "destination unreachable");

    let b1 = opt_routing::plan_routes(g[..], 0, 0, 0);
    assert(!b1.ok && b1.rc == 1);
    let neg_g = [0, -1, 0, 0];
    let b2 = opt_routing::plan_routes(neg_g[..], 2, 0, 1);
    assert(!b2.ok && b2.rc == 2);
    assert(opt_routing::routing_diagnostic(0) == "ok");
    assert(opt_routing::routing_diagnostic(1) == "invalid node count or endpoints");
    assert(opt_routing::routing_diagnostic(2) == "negative edge weight unsupported");
    print("E2E OK");
}
