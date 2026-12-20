# k-integration-sheets

K0597 · 电子表格接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

电子表格 A1 范围解析与单元格预算读取（如 A1:C10）：解析列字母与 1-based 行号、校验起止顺序、总单元格上限与 429 退避。

## 架构与安装

根门面 [`integration_sheets.k`](integration_sheets.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_sheets;`：

```sh
k add kense-labs/k-integration-sheets --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_sheets.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法与倒置 A1 范围、单格范围、总单元格数上限与 429 状态组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
