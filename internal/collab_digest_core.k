namespace collab_digest_core;

import std;

fn has_author(arr: const i64[:], n: i64, a: i64) -> bool {
    for i in 0..n {
        if arr[i] == a { return true; }
    }
    return false;
}
