namespace collab_digest_core;

import std;

inline fn has_author(arr: const i64[:], n: i64, a: i64) -> bool {
    let lim = if n < arr.len { n } else { arr.len };
    for i in 0..lim {
        if arr[i] == a { return true; }
    }
    return false;
}
