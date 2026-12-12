# 有限域契约验证

- 实现提交 `7a2f58b3332145f555e8b70dbe8b47bf728a5434`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按版本顺序应用迁移并校验重放摘要，支持单事务 SQL 计划生成和执行回执。实际执行事务的职责属于调用方。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 4 个，为假的有 28 个。
- 输入边界为已安装版本 1 后的 0 至 7 版本、摘要相等和执行失败组合。
- 契约文件 SHA-256 为 `0fb4deeaece6d9d1f7046ae5555a8aec6e8574b6974737c28422f71301b5df2e`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if version != m.n + 1 || !committed { return false; }` 改为 `    if version != m.n + 2 || !committed { return false; }` 后，第 10 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
