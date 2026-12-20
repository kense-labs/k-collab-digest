import std;
import collab_digest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let ts: const i64[3] = [10, 20, 30];
    let au: const i64[3] = [1, 1, 2];
    var idx: i64 = 0;
    let ss: const i64[4] = [-1, 10, 20, 35];
    let us: const i64[4] = [5, 20, 30, 40];
    for si in 0..4 {
        for ui in 0..4 {
            let exp = ss[si] >= 0 && us[ui] >= ss[si];
            let r = collab_digest::summarize(ts[..], au[..], 3, ss[si], us[ui]);
            var we: i64 = 0;
            var has1 = false; var has2 = false;
            if exp {
                if 10 >= ss[si] && 10 <= us[ui] { we += 1; has1 = true; }
                if 20 >= ss[si] && 20 <= us[ui] { we += 1; has1 = true; }
                if 30 >= ss[si] && 30 <= us[ui] { we += 1; has2 = true; }
            }
            let wu = (if has1 { 1 } else { 0 }) + (if has2 { 1 } else { 0 });
            let post = if exp { r.rc == 0 && r.event_count == we && r.unique_authors == wu } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
