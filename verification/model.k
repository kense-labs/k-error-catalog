import std;
import error_catalog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var cat = error_catalog::Catalog { .. };
    let _ = error_catalog::register_entry(cat, 100, 0, 10);
    let _ = error_catalog::register_entry(cat, 100, 1, 11);
    let _ = error_catalog::register_entry(cat, 200, 0, 20);
    var k: i64 = 0;
    let codes: i64[4] = [0, 100, 200, 300];
    for ci in 4 {
        for loc in -1..4 {
            let c = codes[ci];
            let valid_loc = loc >= 0 && loc <= 2;
            let want = valid_loc && (c == 100 || c == 200);
            var mid: i64 = -1;
            var fb = false;
            let rc = error_catalog::translate_code(cat, c, loc, mid, fb);
            var ok = true;
            if want {
                if rc != 0 { ok = false; }
                if c == 100 && loc == 1 && (mid != 11 || fb) { ok = false; }
                if c == 100 && loc == 2 && (mid != 10 || !fb) { ok = false; }
                if c == 200 && loc != 0 && (mid != 20 || !fb) { ok = false; }
            } else {
                if rc == 0 || mid != -1 || fb { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    let has = error_catalog::has_entry(cat, 100, 1) && error_catalog::count_locales_for_code(cat, 100) == 2;
    let rem = error_catalog::remove_entry(cat, 100, 1);
    let after_rem = !error_catalog::has_entry(cat, 100, 1) && error_catalog::count_locales_for_code(cat, 100) == 1;
    error_catalog::clear_catalog(cat);
    law(k, true, rem, has && after_rem && cat.count == 0);
}
