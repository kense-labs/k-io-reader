# k-io-reader

K 语言的预读流库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

可追加的预读器，预读不推进游标，未找到分隔符时保留原始数据。

## 使用

```k
import io_reader from "kense-labs/k-io-reader@main";
```

[实际接口](io_reader.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为分隔符在长度 0..12 的 13 个位置，另测全部缺失。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
