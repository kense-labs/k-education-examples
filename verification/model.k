import std;
import education_examples from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let c0s: const bool[2] = [false, true];
    let r0s: const bool[2] = [false, true];
    let c1s: const bool[2] = [false, true];
    let r1s: const bool[2] = [false, true];
    for a in 0..2 {
        for b in 0..2 {
            for c in 0..2 {
                for d in 0..2 {
                    let cs: const bool[2] = [c0s[a], c1s[c]];
                    let rs: const bool[2] = [r0s[b], r1s[d]];
                    let exp = !(r0s[b] && !c0s[a]) && !(r1s[d] && !c1s[c]);
                    let r = education_examples::index_examples(cs[..], rs[..], 2);
                    let wcnt = (if c0s[a] { 1 } else { 0 }) + (if c1s[c] { 1 } else { 0 });
                    let post = if exp { r.rc == 0 && r.runnable_count == wcnt } else { r.rc == 2 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
