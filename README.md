# k-build-manifest

K 语言的包声明内省库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

提取 K 根文件中单行 import name from 声明，识别相对路径和带引用的远程包，最多 64 项。不解析多行、转义或块注释。

## 使用

```k
import build_manifest from "kense-labs/k-build-manifest@main";
```

[实际接口](build_manifest.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 个导入名交叉组合，拒绝重复并保持旧结果。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
