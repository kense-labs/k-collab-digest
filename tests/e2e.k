import std;
import collab_digest from "..";

fn main() {
    let ts: const i64[3] = [10, 20, 30];
    let au: const i64[3] = [1, 1, 2];
    let d = collab_digest::summarize(ts[..], au[..], 3, 10, 30);
    assert(d.ok && d.event_count == 3 && d.unique_authors == 2);

    let bad = collab_digest::summarize(ts[..], au[..], 3, 30, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(collab_digest::digest_diagnostic(bad.rc) == "invalid_digest_window");
    print("E2E OK");
}
