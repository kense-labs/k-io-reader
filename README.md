# k-io-reader

K0002 · 预读流 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

可追加的预读器，预读不推进游标，未找到分隔符时保留原始数据。

## 架构与安装

公开接口与实现位于 [`io_reader.k`](io_reader.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import io_reader;`：

```sh
k add kense-labs/k-io-reader --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](io_reader.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：分隔符在长度 0..12 的 13 个位置，另测全部缺失。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
