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

inline fn clear_catalog(cat: Catalog&) {
    cat.count = 0;
}

inline fn has_entry(cat: const Catalog&, code: i64, locale: i64) -> bool {
    for i in cat.count {
        if cat.codes[(i) & 31] == code && cat.locales[(i) & 31] == locale {
            return true;
        }
    }
    return false;
}

inline fn remove_entry(cat: Catalog&, code: i64, locale: i64) -> bool {
    for i in cat.count {
        if cat.codes[(i) & 31] == code && cat.locales[(i) & 31] == locale {
            let last = cat.count - 1;
            cat.codes[(i) & 31] = cat.codes[(last) & 31];
            cat.locales[(i) & 31] = cat.locales[(last) & 31];
            cat.msg_ids[(i) & 31] = cat.msg_ids[(last) & 31];
            cat.count = last;
            return true;
        }
    }
    return false;
}

inline fn count_locales_for_code(cat: const Catalog&, code: i64) -> i64 {
    var n: i64 = 0;
    for i in cat.count {
        if cat.codes[(i) & 31] == code { n += 1; }
    }
    return n;
}

inline fn translate_code(cat: Catalog&, code: i64, locale: i64, msg_id: i64&, used_fallback: bool&) -> i64 {
    msg_id = -1;
    used_fallback = false;
    if code <= 0 || locale < 0 || locale > 2 {
        return 1;
    }
    var fb_idx: i64 = -1;
    for i in cat.count {
        if cat.codes[(i) & 31] == code {
            let loc = cat.locales[(i) & 31];
            if loc == locale {
                msg_id = cat.msg_ids[(i) & 31];
                return 0;
            }
            if loc == 0 {
                fb_idx = i;
            }
        }
    }
    if fb_idx >= 0 {
        msg_id = cat.msg_ids[(fb_idx) & 31];
        used_fallback = true;
        return 0;
    }
    return 2;
}
