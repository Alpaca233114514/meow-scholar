# 四方张量的精确提取

[论文 PDF](paper.pdf) · [原投稿 #2](https://github.com/Alpaca233114514/meow-scholar/pull/2) · [英文证明](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/proof.md)

© 2026 Orchard contributors。[原文](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/paper.zh-CN.pdf) 采用 [知识共享署名 4.0 国际许可协议（CC BY 4.0）](https://creativecommons.org/licenses/by/4.0/deed.zh-hans)。本目录的 `paper.pdf` 依原许可收录，仅变更文件名与路径，内容未改。复用请注明作者、来源、许可及所作改动。详见[原作者的署名说明](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/NOTICE.md)。

## 研究问题

四个参与者各自只能做有理线性变换，能同时保留多少对独立标签？论文区分允许额外共享标签的渐近提取、不借标签的渐近提取，以及固定三份输入时的精确最优值。

## 第 16 页的形式化范围

[作者的 Lean 工程](https://github.com/renellis-dev/orchard/tree/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/lean) 使用 Lean 4.19.0 和 mathlib v4.19.0，固定于上游提交 `340613f4dd85f9b005ead14629b27b708cb66418`。该工程含多个模块，与本站单文件检查分开记录。

| 论文中的问题 | 形式化入口 |
|---|---|
| 非零有理参数 κ，允许次指数标签时的提取率为 2 | `Readable.eto_extraction_rate` |
| 不借标签时，覆盖所有充分大的份数且极限为 2 | `Readable.unassisted_all`、`Readable.unassisted_limit` |
| κ = −1，三份输入且无辅助标签时，4 × 4 可达且 MN ≤ 16 | `ExactExtraction.three_copy_optimum`、`Readable.bridge`、`Readable.signed_three` |
| 第 7 页重排构造、第 14 页轨道障碍与等式 | `Relabel.lean`、`Orbit.lean` |

**上游未覆盖**的一般结论包括稀疏矩阵的 log₂ s 提取率、谱比较以及第 7–14 页的其他推导。形式定义是否忠实表达原问题仍需人工评审。作者披露文稿、验证程序与证明由同一 AI 助手完成。

## 补充证明 · 稀疏矩阵

喵刊通过 Codex 新增了[五项目标的 Lean 证明与重放程序](../../../verification/MS-2026-0004/README.md)，沿用上游的四方映射定义。一般矩阵已验证有限份上界、速率上界和等度行筛选。对非零秩一矩阵，无辅助标签时每个份数的最优乘积恰为 sⁿ。五项均已通过本地内核重放。

一般高秩稀疏矩阵仍缺达到上界的渐近构造证明，不能据此认定定理 1 已完整形式化。

## 本地核验记录

Codex 在 Windows 沙箱中使用 Lean 4.19.0 和 mathlib v4.19.0 的锁定依赖，按导入顺序用 `lean -o` 编译了上游原始源码。17 个模块全部通过。随后在独立检查文件中逐项运行 `#print axioms`，下列 12 个目标的依赖均为 `propext`、`Classical.choice` 和 `Quot.sound`。

| 模块组 | 本次检查的完整名称 |
|---|---|
| 三份输入 | `ExactExtraction.question_after_C6`、`ExactExtraction.three_copy_optimum` |
| 提取率 | `Readable.eto_extraction_rate`、`Readable.unassisted_all`、`Readable.unassisted_limit` |
| 定义衔接 | `Readable.bridge`、`Readable.signed_three` |
| 重排 | `Relabelled.original`、`Relabelled.exact_all`、`Relabelled.cheaper` |
| 轨道 | `EdgeSum.obstruction`、`EdgeSum.sharp` |

`lean --run ReplayProject.lean` 退出码为 0。重放仅预载上游依赖，重新检查了 395 个安全声明，其中包含 289 个定理条目。程序跳过了 604 个不安全或部分定义的代码生成条目。12 个目标均出现在重放结果中。

本次未运行上游的 Python 有限计算复现，也未完成独立人工评审。此记录不授予整篇论文 Lean 认证。

### 复核方式

在隔离环境进入上游 `cases/atg/lean`，依次执行 `lake update`、`lake exe cache get`、`lake build` 和 `lake env lean --run ReplayProject.lean`。另见作者提供的[构建记录](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/checks/lean-check.txt)和[内核重放记录](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/checks/kernel-replay.txt)。
