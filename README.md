# k-sql-migrate

K0605 · 版本化迁移 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按版本顺序应用迁移并校验重放摘要，支持单事务 SQL 计划生成和执行回执。实际执行事务的职责属于调用方。

## 架构与安装

公开接口与实现位于 [`sql_migrate.k`](sql_migrate.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sql_migrate;`：

```sh
k add kense-labs/k-sql-migrate --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](sql_migrate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：已安装版本 1 后的 0 至 7 版本、摘要相等和执行失败组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
