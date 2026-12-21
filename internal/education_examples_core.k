namespace education_examples_core;

import std;

inline fn count_true(arr: const bool[:], n: i64) -> i64 {
    var c: i64 = 0;
    for i in 0..n { if arr[i] { c += 1; } }
    return c;
}
