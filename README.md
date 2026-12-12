# k-sql-migrate

K 语言的版本化迁移库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按版本顺序应用迁移并校验重放摘要，支持单事务 SQL 计划生成和执行回执。实际执行事务的职责属于调用方。

## 使用

```k
import sql_migrate from "kense-labs/k-sql-migrate@main";
```

[实际接口](sql_migrate.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为已安装版本 1 后的 0 至 7 版本、摘要相等和执行失败组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
