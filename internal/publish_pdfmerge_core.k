namespace publish_pdfmerge_core;

import std;

inline fn count_unique_pages(order: const i64[:], n: i64) -> i64 {
    var uniq: i64 = 0;
    for i in 0..n {
        var dup = false;
        for j in 0..i {
            if order[j] == order[i] { dup = true; break; }
        }
        if !dup { uniq += 1; }
    }
    return uniq;
}
