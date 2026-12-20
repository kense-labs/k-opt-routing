import std;
import opt_routing from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for e01 in 0..3 {
        for e12 in 0..3 {
            for e02 in 0..2 {
                let g = [0, e01, if e02 == 1 { 4 } else { 0 }, 0, 0, e12, 0, 0, 0];
                let res = opt_routing::plan_routes(g[..], 3, 0, 2);
                let via = if e01 > 0 && e12 > 0 { e01 + e12 } else { 999 };
                let dir = if e02 == 1 { 4 } else { 999 };
                let best = if via < dir { via } else { dir };
                let expected = best < 999;
                let post = if expected {
                    res.rc == 0 && res.distance == best
                } else {
                    res.rc == 3
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
