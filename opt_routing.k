namespace opt_routing;

import std;
import .internal.opt_routing_core;

struct RoutePlan {
    ok:       bool = false,
    rc:       i64  = 0,
    distance: i64  = 0,
    hops:     i64  = 0,
}

fn routing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid node count or endpoints"; }
    if rc == 2 { return "negative edge weight unsupported"; }
    return "destination unreachable";
}

// adj[u*n + v] == 0 means no edge (for u != v); positive means edge weight
fn plan_routes(adj: const i64[:], n: i64, src: i64, dst: i64) -> RoutePlan {
    if n < 1 || n > 6 || adj.len != n * n || src < 0 || src >= n || dst < 0 || dst >= n {
        return RoutePlan { ok: false, rc: 1, .. };
    }
    for i in 0..adj.len {
        if adj[i] < 0 { return RoutePlan { ok: false, rc: 2, .. }; }
    }
    let inf: i64 = 1000000000;
    var dist: i64[6]  = [1000000000; 6];
    var hops: i64[6]  = [0; 6];
    var vis:  bool[6] = [false; 6];
    dist[src] = 0;
    for step in 0..n {
        let u = opt_routing_core::pick_nearest(dist[..], vis[..], n);
        if u == -1 || dist[u] >= inf { break; }
        vis[u] = true;
        for v in 0..n {
            let w = adj[u * n + v];
            if w > 0 && dist[u] + w < dist[v] {
                dist[v] = dist[u] + w;
                hops[v] = hops[u] + 1;
            }
        }
    }
    if dist[dst] >= 1000000000 {
        return RoutePlan { ok: false, rc: 3, .. };
    }
    return RoutePlan { ok: true, rc: 0, distance: dist[dst], hops: hops[dst] };
}
