# 有限域契约验证

- 实现提交 `9d5244af509dbd9ad0b7b56af5044c560e279781`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为公历 1–9999 年日期加减天数，支持从 Unix 秒取 UTC 日期、取零点秒值。先验证日期和偏移再计算，越界不修改目标。不涉及本地时区和闰秒。
- [独立判据及枚举](model.k) 生成 490 个观察值，期望为真的有 336 个，为假的有 154 个。
- 输入边界为14 个独立列明的平年和闰年、2 月 26–30 日及偏移 -3 至 3 天，检查跨月结果、无效日期与输入输出保留。端到端另测完整 400 年周期序号往返、负时间戳、跨年、最大最小日期和极端偏移。
- 契约文件 SHA-256 为 `953aa12422471f6efba52ded9cc6d9ab9e10a9bb7c0666ff291750f2595f80eb`。

## 结果

```text
states: 979 generated, 490 distinct, 0 left on queue, depth 2
actions (times enabled): Done=489 Evaluate=489
VERDICT: PASS
states: 981 generated, 491 distinct, 0 left on queue, depth 2
actions (times enabled): Done=490 Evaluate=490
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `n + delta, out` 改为 `n + delta + 1, out` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
