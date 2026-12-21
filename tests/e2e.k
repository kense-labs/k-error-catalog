import std;
import error_catalog from "..";

fn main() {
    var cat = error_catalog::Catalog { .. };
    assert(error_catalog::register_entry(cat, 100, 0, 1000) == 0);
    assert(error_catalog::register_entry(cat, 100, 1, 1001) == 0);
    assert(error_catalog::register_entry(cat, 200, 0, 2000) == 0);
    var mid: i64 = -1;
    var fb = false;
    // 01: exact match + fallback to en
    assert(error_catalog::translate_code(cat, 100, 1, mid, fb) == 0 && mid == 1001 && !fb);
    assert(error_catalog::translate_code(cat, 200, 2, mid, fb) == 0 && mid == 2000 && fb);

    // 02: unsupported locale & missing code
    let rc_loc = error_catalog::translate_code(cat, 100, 3, mid, fb);
    assert(rc_loc == 1 && error_catalog::catalog_diagnostic(rc_loc) == "unsupported locale or invalid code");
    let rc_miss = error_catalog::translate_code(cat, 999, 0, mid, fb);
    assert(rc_miss == 2 && error_catalog::catalog_diagnostic(rc_miss) == "error code not registered");

    // 03: update existing locale entry cleanly
    assert(error_catalog::register_entry(cat, 100, 1, 1099) == 0);
    assert(error_catalog::translate_code(cat, 100, 1, mid, fb) == 0 && mid == 1099 && !fb);

    // 04: invalid register_entry rejected & ok diagnostic
    assert(error_catalog::register_entry(cat, 0, 0, 1) == 1);
    assert(error_catalog::catalog_diagnostic(0) == "ok");
    // 05: has_entry, count_locales_for_code, remove_entry, clear_catalog
    assert(error_catalog::has_entry(cat, 100, 1) && !error_catalog::has_entry(cat, 100, 2));
    assert(error_catalog::count_locales_for_code(cat, 100) == 2 && error_catalog::count_locales_for_code(cat, 200) == 1);
    assert(error_catalog::remove_entry(cat, 100, 1) && !error_catalog::has_entry(cat, 100, 1) && !error_catalog::remove_entry(cat, 100, 1));
    error_catalog::clear_catalog(cat);
    assert(cat.count == 0 && error_catalog::count_locales_for_code(cat, 100) == 0);
    print("E2E OK");
}
