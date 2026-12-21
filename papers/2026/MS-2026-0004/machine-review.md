# 🤖 机器评审 · MS-2026-0004 v1

**结论为限定范围通过。** 本次评审覆盖《四方张量的精确提取》的五项稀疏矩阵补证。一般高秩情形的渐近下界仍缺证明，本文保持预印本状态。

OpenAI Codex 参与了补证编写和本次机器核对，二者没有独立性。本记录不代表第三方人工意见。原稿作者披露原文和上游证明由同一 AI 助手完成。

## 核对依据

对照[原稿](paper.pdf)、[英文论证第 2、3 节](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/proof.md)、[四方局部映射定义](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/lean/Rate.lean)与[本次补证](https://github.com/Alpaca233114514/meow-scholar/blob/ff9e1df58bf04776c1a9055dc0a6ed4107b93de15956fe42165034f2e25b9d60/verification/MS-2026-0004/Sparse.lean)。上游的四个映射各自只读取本方输入和直和标签。补证直接使用该定义，未给任何一方增加对另一方输入的访问权。

## 逐项意见

| 目标 | 机器核对结果 |
|---|---|
| `powerBound` | 通过。中间指标只计非零位置和 J 个直和标签。张量幂的每个非零位置恰对应 n 个原矩阵非零位置，因而 MN ≤ J·sⁿ。此处 s 是非零项数，与矩阵秩不同。 |
| `scoreBound` | 通过。n、J、M、N 均为正，用可行性排除了 s = 0，再由 J ≤ 2^(ηn) 取对数得到逐个可行值的上界。此步没有证明极限存在。 |
| `regularRows` | 通过。计数向量至多有 (h+1)ᵘ 种，按非零项总数选最大组，得到 qd·(h+1)ᵘ ≥ sʰ。若 s > 0，该式迫使 q、d 都为正。选出的行不保证有共同的非零列，后续构造须允许各行选择不同列。 |
| `separablePower` | 通过。对行列乘积形式，局部缩放只在非零坐标上求逆。零行、零列不进入输出。零矩阵可导致零维输出，因此正维提取结论仅用于非零矩阵。 |
| `rankOneExact` | 通过。非零主元与全部二阶子式为零给出行列分解。将可达性与 J = 1 的上界合用，得到每个 n 的精确最优乘积 sⁿ。 |

## 证据和边界

[专项 CI 记录](https://github.com/Alpaca233114514/meow-scholar/actions/runs/50763102594/job/156647096081) 使用 Lean 4.19.0 和 mathlib v4.19.0。五个声明均仅依赖 `propext`、`Classical.choice`、`Quot.sound`，新增模块通过内核重放。详见[复核方法](../../../verification/MS-2026-0004/README.md)。

本次未评审全文的创新性、谱比较论证或 Python 有限计算。建议后续优先核对各行支撑集不同的插值步骤，以及跨轮复用标签之前是否已抽取常数项。原稿已有的 12 个目标另见[上游核验记录](README.md#本地核验记录)。
