namespace collab_digest;

import std;
import .internal.collab_digest_core;

struct DigestSummary {
    ok:             bool = false,
    rc:             i64  = 0,
    event_count:    i64  = 0,
    unique_authors: i64  = 0,
}

inline fn digest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_digest_window";
}

inline fn summarize(ts: const i64[:], authors: const i64[:], n: i64, since_ts: i64, until_ts: i64) -> DigestSummary {
    if since_ts < 0 || until_ts < since_ts || n < 0 || n > 16 || n > ts.len || n > authors.len {
        return DigestSummary { ok: false, rc: 1, .. };
    }
    var uniq: i64[16] = [0; 16];
    var ucnt: i64     = 0;
    var ecnt: i64     = 0;
    for i in 0..n {
        if ts[i] >= since_ts && ts[i] <= until_ts {
            ecnt += 1;
            if !collab_digest_core::has_author(uniq[..], ucnt, authors[i]) {
                uniq[ucnt] = authors[i];
                ucnt += 1;
            }
        }
    }
    return DigestSummary { ok: true, rc: 0, event_count: ecnt, unique_authors: ucnt };
}
