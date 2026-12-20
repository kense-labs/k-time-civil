# k-time-civil

K0046 · 公历日期 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

公历 1–9999 年日期加减天数，支持从 Unix 秒取 UTC 日期、取零点秒值。先验证日期和偏移再计算，越界不修改目标。不涉及本地时区和闰秒。

## 架构与安装

公开接口与实现位于 [`time_civil.k`](time_civil.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_civil;`：

```sh
k add kense-labs/k-time-civil --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_civil.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：14 个独立列明的平年和闰年、2 月 26–30 日及偏移 -3 至 3 天，检查跨月结果、无效日期与输入输出保留。端到端另测完整 400 年周期序号往返、负时间戳、跨年、最大最小日期和极端偏移。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
