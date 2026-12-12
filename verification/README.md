# 有限域契约验证

- 实现提交 `be790ef3231bae671aefb66a715f9277e73ec1e9`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为可追加的预读器，预读不推进游标，未找到分隔符时保留原始数据。
- [独立判据及枚举](model.k) 生成 26 个观察值，期望为真的有 13 个，为假的有 13 个。
- 输入边界为分隔符在长度 0..12 的 13 个位置，另测全部缺失。
- 契约文件 SHA-256 为 `23b45e7f4589b9da146cbba895eabcad2bc5bd62b7538d98bdadb1c08a6d04e5`。

## 结果

```text
states: 51 generated, 26 distinct, 0 left on queue, depth 2
actions (times enabled): Done=25 Evaluate=25
VERDICT: PASS
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for i in s.pos..s.data.len { if s.data[i] == sep { out.append(s.data[s.pos..i]); return true; } } return false;` 改为 `    for i in s.pos..s.data.len { if s.data[i] != sep { out.append(s.data[s.pos..i]); return true; } } return false;` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
