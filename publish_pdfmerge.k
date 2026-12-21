namespace publish_pdfmerge;

import std;
import .internal.publish_pdfmerge_core;

struct MergePlan {
    ok:                  bool = false,
    rc:                  i64  = 0,
    output_pages:        i64  = 0,
    unique_source_pages: i64  = 0,
}

inline fn pdfmerge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_merge_plan_or_source"; }
    return "page_index_out_of_bounds";
}

inline fn merge_pages(src_pages: i64, order: const i64[:], n: i64) -> MergePlan {
    if src_pages <= 0 || n <= 0 || n > 16 || n > order.len {
        return MergePlan { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if order[i] < 1 || order[i] > src_pages {
            return MergePlan { ok: false, rc: 2, .. };
        }
    }
    return MergePlan { ok: true, rc: 0, output_pages: n, unique_source_pages: publish_pdfmerge_core::count_unique_pages(order, n) };
}
