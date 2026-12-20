namespace opt_routing_core;

import std;

fn pick_nearest(dist: const i64[:], vis: const bool[:], n: i64) -> i64 {
    var best: i64 = -1;
    for i in 0..n {
        if !vis[i] && (best == -1 || dist[i] < dist[best]) {
            best = i;
        }
    }
    return best;
}
