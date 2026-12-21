namespace opt_routing;

import std;
import .internal.opt_routing_core;

struct RoutePlan {
    ok:       bool = false,
    rc:       i64  = 0,
    distance: i64  = 0,
    hops:     i64  = 0,
}

inline fn routing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid node count or endpoints"; }
    if rc == 2 { return "negative edge weight unsupported"; }
    return "destination unreachable";
}

// adj[u*n + v] == 0 means no edge (for u != v); positive means edge weight
inline fn plan_routes(adj: const i64[:], n: i64, src: i64, dst: i64) -> RoutePlan {
    if n < 1 || n > 6 || adj.len != n * n || src < 0 || src >= n || dst < 0 || dst >= n {
        return RoutePlan { ok: false, rc: 1, .. };
    }
    var am: i64[64] = [0; 64];
    for i in 0..adj.len {
        let w = adj[i];
        if w < 0 { return RoutePlan { ok: false, rc: 2, .. }; }
        am[i & 63] = w;
    }
    let inf: i64 = 1000000000;
    var dist: i64[8]  = [1000000000; 8];
    var hops: i64[8]  = [0; 8];
    var vis:  bool[8] = [false; 8];
    dist[src & 7] = 0;
    for step in 0..n {
        let u = opt_routing_core::pick_nearest(dist, vis, n);
        if u == -1 || dist[u & 7] >= inf { break; }
        let ui = u & 7;
        vis[ui] = true;
        if ui == dst { break; }
        let du = dist[ui];
        let hu = hops[ui] + 1;
        let un = ui * n;
        for v in 0..n {
            let vi = v & 7;
            let w = am[(un + vi) & 63];
            if w > 0 && du + w < dist[vi] {
                dist[vi] = du + w;
                hops[vi] = hu;
            }
        }
    }
    if dist[dst] >= 1000000000 {
        return RoutePlan { ok: false, rc: 3, .. };
    }
    return RoutePlan { ok: true, rc: 0, distance: dist[dst & 7], hops: hops[dst & 7] };
}
