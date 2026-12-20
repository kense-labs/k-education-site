import std;
import education_site from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pgs: const i64[2] = [0, 5];
    let bls: const i64[2] = [0, 1];
    let fes: const i64[4] = [-1, 0, 1, 2];
    for pi in 0..2 {
        for bi in 0..2 {
            for fi in 0..4 {
                let exp = pgs[pi] > 0 && bls[bi] == 0 && fes[fi] == 0;
                let r = education_site::generate_site(pgs[pi], bls[bi], fes[fi]);
                let post = if exp { r.rc == 0 && r.artifact_files == 7 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
