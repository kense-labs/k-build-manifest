# 有限域契约验证

- 实现提交 `030261a0942c7136997b19164b31bc719bae4494`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为提取 K 根文件中单行 import name from 声明，识别相对路径和带引用的远程包，最多 64 项。不解析多行、转义或块注释。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 56 个，为假的有 8 个。
- 输入边界为8 个导入名交叉组合，拒绝重复并保持旧结果。
- 契约文件 SHA-256 为 `74598b17b0430ba5da794fba2d162fd7fcd6d4cc3317fe62b9f7fc81436b3e97`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        for j in tmp.n { if tmp.names[j][..] == name { return false; } }` 改为 `        for j in tmp.n { if tmp.names[j][..] != name { return false; } }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
