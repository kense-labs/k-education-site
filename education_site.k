namespace education_site;

import std;
import .internal.education_site_core;

struct SiteBuild {
    ok:             bool = false,
    rc:             i64  = 0,
    artifact_files: i64  = 0,
}

inline fn site_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_docs_site_or_negative_counts"; }
    return "site_blocked_by_broken_links_or_failed_examples";
}

inline fn generate_site(pages: i64, broken_links: i64, failed_examples: i64) -> SiteBuild {
    if pages <= 0 || broken_links < 0 || failed_examples < 0 {
        return SiteBuild { ok: false, rc: 1, .. };
    }
    if broken_links > 0 || failed_examples > 0 {
        return SiteBuild { ok: false, rc: 2, .. };
    }
    return SiteBuild { ok: true, rc: 0, artifact_files: education_site_core::calc_assets(pages) };
}
