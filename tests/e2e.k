import std;
import education_examples from "..";

fn main() {
    let c:   const bool[3] = [true, true, false];
    let req: const bool[3] = [true, true, false];
    let r = education_examples::index_examples(c[..], req[..], 3);
    assert(r.ok && r.runnable_count == 2 && r.total_count == 3);

    let req2: const bool[3] = [true, true, true];
    let bad = education_examples::index_examples(c[..], req2[..], 3);
    assert(!bad.ok && bad.rc == 2);
    assert(education_examples::examples_diagnostic(bad.rc) == "required_example_failed_to_compile");

    let e1 = education_examples::index_examples(c[..], req[..], 0);
    assert(!e1.ok && e1.rc == 1);
    assert(education_examples::examples_diagnostic(0) == "ok");
    assert(education_examples::examples_diagnostic(1) == "empty_examples_directory");
    print("E2E OK");
}
