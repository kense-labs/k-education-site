import std;
import education_site from "..";

fn main() {
    let s = education_site::generate_site(10, 0, 0);
    assert(s.ok && s.artifact_files == 12);

    let blk = education_site::generate_site(10, 0, 1);
    assert(!blk.ok && blk.rc == 2);
    assert(education_site::site_diagnostic(blk.rc) == "site_blocked_by_broken_links_or_failed_examples");

    let e1 = education_site::generate_site(0, 0, 0);
    assert(!e1.ok && e1.rc == 1);
    assert(education_site::site_diagnostic(0) == "ok");
    assert(education_site::site_diagnostic(1) == "empty_docs_site_or_negative_counts");
    print("E2E OK");
}
