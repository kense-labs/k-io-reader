# 有限域契约验证

- 实现提交 `aed8be92d179a8fcd0175f50ff27b32b7cbdd71c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为可追加的预读器，预读不推进游标，未找到分隔符时保留原始数据。
- [独立判据及枚举](model.k) 生成 34 个观察值，期望为真的有 20 个，为假的有 14 个。
- 输入边界为分隔符在长度 0..12 的 13 个位置，另测全部缺失。
- 契约文件 SHA-256 为 `1fee2659af3425d87ff49c0af22272dced64ddadd6f611249112b9a2bb1cd160`。

## 结果

```text
states: 67 generated, 34 distinct, 0 left on queue, depth 2
actions (times enabled): Done=33 Evaluate=33
VERDICT: PASS
states: 69 generated, 35 distinct, 0 left on queue, depth 2
actions (times enabled): Done=34 Evaluate=34
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `inline fn peek_until(s: Reader&, sep: u8, out: u8[>..]&) -> bool {
    let n = s.data.len;
    for i in s.pos..n {
        if s.data[i] == sep {` 改为 `inline fn peek_until(s: Reader&, sep: u8, out: u8[>..]&) -> bool {
    let n = s.data.len;
    for i in s.pos..n {
        if s.data[i] != sep {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
