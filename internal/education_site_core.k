namespace education_site_core;

import std;

inline fn calc_assets(pages: i64) -> i64 {
    return pages + 2; // pages + index + search.json
}
