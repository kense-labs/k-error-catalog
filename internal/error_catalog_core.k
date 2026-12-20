namespace error_catalog_core;
import std;

fn lookup_exact(codes: i64[32], locales: i64[32], n: i64, code: i64, locale: i64) -> i64 {
    for i in n {
        if codes[i] == code && locales[i] == locale {
            return i;
        }
    }
    return -1;
}
