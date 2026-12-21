namespace error_catalog;
import std;
import .internal.error_catalog_core;

struct Catalog {
    count:   i64     = 0,
    codes:   i64[32] = [0; 32],
    locales: i64[32] = [0; 32],
    msg_ids: i64[32] = [0; 32],
}

inline fn catalog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported locale or invalid code"; }
    return "error code not registered";
}

inline fn register_entry(cat: Catalog&, code: i64, locale: i64, msg_id: i64) -> i64 {
    if code <= 0 || locale < 0 || locale > 2 || msg_id < 0 || cat.count >= 32 {
        return 1;
    }
    let ex = error_catalog_core::lookup_exact(cat.codes, cat.locales, cat.count, code, locale);
    if ex >= 0 {
        cat.msg_ids[(ex) & 31] = msg_id;
        return 0;
    }
    cat.codes[(cat.count) & 31] = code;
    cat.locales[(cat.count) & 31] = locale;
    cat.msg_ids[(cat.count) & 31] = msg_id;
    cat.count += 1;
    return 0;
}

inline fn translate_code(cat: Catalog&, code: i64, locale: i64, msg_id: i64&, used_fallback: bool&) -> i64 {
    msg_id = -1;
    used_fallback = false;
    if code <= 0 { return 1; }
    if locale < 0 || locale > 2 {
        return 1;
    }
    let direct = error_catalog_core::lookup_exact(cat.codes, cat.locales, cat.count, code, locale);
    if direct >= 0 {
        msg_id = cat.msg_ids[(direct) & 31];
        return 0;
    }
    if locale != 0 {
        let fb = error_catalog_core::lookup_exact(cat.codes, cat.locales, cat.count, code, 0);
        if fb >= 0 {
            msg_id = cat.msg_ids[(fb) & 31];
            used_fallback = true;
            return 0;
        }
    }
    return 2;
}
