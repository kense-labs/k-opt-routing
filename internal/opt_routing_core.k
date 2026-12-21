namespace opt_routing_core;

import std;

inline fn pick_nearest(dist: const i64[8]&, vis: const bool[8]&, n: i64) -> i64 {
    var best:   i64 = -1;
    var best_d: i64 = 1000000001;
    for i in 0..n {
        let idx = i & 7;
        if !vis[idx] && (best == -1 || dist[idx] < best_d) {
            best = idx;
            best_d = dist[idx];
        }
    }
    return best;
}
