# k-error-catalog

K0077 · 错误文案目录 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多语言错误文案目录，支持 en(0)/zh(1)/ja(2) 区域注册与查询，目标语言缺失时确定性回退至 en(0)，拒绝非法区域或未知错误码。

## 架构与安装

根门面 [`error_catalog.k`](error_catalog.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_catalog;`：

```sh
k add kense-labs/k-error-catalog --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_catalog.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：注册错误码 100(en+zh) 与 200(仅en)，枚举错误码 {100,200,300} 与区域 -1..3，验证精准命中、en 回退与非法区域拒绝。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
