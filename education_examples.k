namespace education_examples;

import std;
import .internal.education_examples_core;

struct ExampleCatalog {
    ok:             bool = false,
    rc:             i64  = 0,
    runnable_count: i64  = 0,
    total_count:    i64  = 0,
}

inline fn examples_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_examples_directory"; }
    return "required_example_failed_to_compile";
}

inline fn index_examples(compiled: const bool[:], required: const bool[:], n: i64) -> ExampleCatalog {
    if n <= 0 || n > compiled.len || n > required.len {
        return ExampleCatalog { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if required[i] && !compiled[i] {
            return ExampleCatalog { ok: false, rc: 2, runnable_count: 0, total_count: n };
        }
    }
    return ExampleCatalog { ok: true, rc: 0, runnable_count: education_examples_core::count_true(compiled, n), total_count: n };
}
