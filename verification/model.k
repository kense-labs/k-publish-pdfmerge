import std;
import publish_pdfmerge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let srcs: const i64[2] = [0, 3];
    let p0s:  const i64[4] = [0, 1, 3, 4];
    let p1s:  const i64[2] = [1, 4];
    for si in 0..2 {
        for a in 0..4 {
            for b in 0..2 {
                let ord: const i64[2] = [p0s[a], p1s[b]];
                let exp = srcs[si] > 0 && p0s[a] >= 1 && p0s[a] <= srcs[si] && p1s[b] >= 1 && p1s[b] <= srcs[si];
                let r = publish_pdfmerge::merge_pages(srcs[si], ord[..], 2);
                let wu = if p0s[a] == p1s[b] { 1 } else { 2 };
                let post = if exp { r.rc == 0 && r.output_pages == 2 && r.unique_source_pages == wu } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
