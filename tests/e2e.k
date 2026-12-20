import std;
import publish_pdfmerge from "..";

fn main() {
    let ord: const i64[3] = [3, 1, 3];
    let r = publish_pdfmerge::merge_pages(4, ord[..], 3);
    assert(r.ok && r.output_pages == 3 && r.unique_source_pages == 2);

    let bad_ord: const i64[2] = [1, 5];
    let bad = publish_pdfmerge::merge_pages(4, bad_ord[..], 2);
    assert(!bad.ok && bad.rc == 2);
    assert(publish_pdfmerge::pdfmerge_diagnostic(bad.rc) == "page_index_out_of_bounds");

    let b1 = publish_pdfmerge::merge_pages(0, ord[..], 1);
    assert(!b1.ok && b1.rc == 1);
    assert(publish_pdfmerge::pdfmerge_diagnostic(0) == "ok");
    assert(publish_pdfmerge::pdfmerge_diagnostic(1) == "empty_merge_plan_or_source");
    print("E2E OK");
}
