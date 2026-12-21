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

**未覆盖**的一般结论包括稀疏矩阵的 log₂ s 提取率、谱比较以及第 7–14 页的其他推导。形式定义是否忠实表达原问题仍需人工评审。作者披露文稿、验证程序与证明由同一 AI 助手完成。

在隔离环境进入上游 `cases/atg/lean`，依次执行 `lake update`、`lake exe cache get`、`lake build` 和 `lake env lean --run ReplayProject.lean`。另见作者提供的[构建记录](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/checks/lean-check.txt)和[内核重放记录](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/checks/kernel-replay.txt)。
