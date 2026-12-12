# k-time-civil

K0046 · 公历日期 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

公历 1–9999 年日期加减天数，支持从 Unix 秒取 UTC 日期、取零点秒值。先验证日期和偏移再计算，越界不修改目标。不涉及本地时区和闰秒。

## 使用与验证

在消费项目运行 `k add kense-labs/k-time-civil` 和 `k lock`，然后在源码中使用 `import time_civil;`。

[实现](time_civil.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

14 个独立列明的平年和闰年、2 月 26–30 日及偏移 -3 至 3 天，检查跨月结果、无效日期与输入输出保留。端到端另测完整 400 年周期序号往返、负时间戳、跨年、最大最小日期和极端偏移。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
