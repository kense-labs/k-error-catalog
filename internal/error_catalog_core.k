namespace error_catalog_core;
import std;

inline fn lookup_exact(codes: const i64[32]&, locales: const i64[32]&, n: i64, code: i64, locale: i64) -> i64 {
    for i in n {
        if codes[(i) & 31] == code && locales[(i) & 31] == locale {
            return i;
        }
    }
    return -1;
}
