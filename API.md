# 错误文案目录接口草案

建议导入名为 `error_catalog`。以下为讨论用伪签名，未承诺 K ABI。

```text
register_entry(cat, code, locale, msg_id) -> i64
translate_code(cat, code, locale, msg_id, used_fallback) -> i64
has_entry(cat, code, locale) -> bool
remove_entry(cat, code, locale) -> bool
count_locales_for_code(cat, code) -> i64
clear_catalog(cat)
catalog_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 结构化错误，首个夹具使用「为错误文案目录构造最小有效结构化错误，调用 translate_code。对照组覆盖单层和三层嵌套失败」 |
| 成功 | 返回可追溯诊断，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少位置时仍能读取原始原因 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
