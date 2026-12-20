# k-build-manifest

K0882 · 包声明内省 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

提取 K 根文件中单行 import name from 声明，识别相对路径和带引用的远程包，最多 64 项。不解析多行、转义或块注释。

## 架构与安装

公开接口与实现位于 [`build_manifest.k`](build_manifest.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_manifest;`：

```sh
k add kense-labs/k-build-manifest --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_manifest.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：8 个导入名交叉组合，拒绝重复并保持旧结果。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
