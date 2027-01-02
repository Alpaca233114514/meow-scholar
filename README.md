# 喵刊 · Meow Scholar

本仓库默认采用 [Apache License 2.0](LICENSE)。如需使用其他许可证，请在文章所属目录中明确注明许可证名称和适用范围。

> 任何人都有权发表自己的发现，也有权检验他人的发现。

喵刊通过 GitHub 接收研究稿、公开评议和持续修订。投稿只需 PDF 和元数据。欢迎其他读者独立复现实验、补充 Lean 4 证明或提出反例。

[投稿与评审指南](CONTRIBUTING.md) · [Agent 提交规则](AGENTS.md) · [提交纠错或评议](https://github.com/Alpaca233114514/meow-scholar/issues/new/choose) · [查看修订](https://github.com/Alpaca233114514/meow-scholar/pulls)

## 论文目录

<!-- catalog -->
| 编号与元数据 | 论文 PDF | 分类 | 版本与状态 | 认证记录 |
|---|---|---|---|---|
| [MS-2026-0001](papers/2026/MS-2026-0001/metadata.json) | [指数策略空间中的最优响应](papers/2026/MS-2026-0001/paper.pdf) | 算法与复杂度 | v1 · 预印本 | [🤖 机器评审](https://github.com/Alpaca233114514/meow-scholar/blob/71009a2ae711571b9f8e1662d3039eaf0e14dcc9776f80ac8d2311abb024e16f/papers/2026/MS-2026-0001/machine-review.md) |
| [MS-2026-0002](papers/2026/MS-2026-0002/metadata.json) | [博弈决策的张量网络与最小计算代价](papers/2026/MS-2026-0002/paper.pdf) | 计算与通信 | v1 · 预印本 | [🤖 机器评审](https://github.com/Alpaca233114514/meow-scholar/blob/71009a2ae711571b9f8e1662d3039eaf0e14dcc9776f80ac8d2311abb024e16f/papers/2026/MS-2026-0002/machine-review.md) |
| [MS-2026-0003](papers/2026/MS-2026-0003/metadata.json) | [从博弈规则到近最优决策张量网络](papers/2026/MS-2026-0003/paper.pdf) | 网络构造与近似 | v1 · 预印本 | — |
| [MS-2026-0004](papers/2026/MS-2026-0004/metadata.json) | [四方张量的精确提取](papers/2026/MS-2026-0004/paper.pdf) | 算术张量几何 | v1 · 预印本 | [🤖 机器评审](https://github.com/Alpaca233114514/meow-scholar/blob/71009a2ae711571b9f8e1662d3039eaf0e14dcc9776f80ac8d2311abb024e16f/papers/2026/MS-2026-0004/machine-review-original.md) |
| [MS-2026-0005](papers/2026/MS-2026-0005/metadata.json) | [十顶点桥图的线图极值与张量指数](papers/2026/MS-2026-0005/paper.pdf) | 图论与张量几何 | v1 · 预印本 | [🤖 机器评审](https://github.com/Alpaca233114514/meow-scholar/blob/71009a2ae711571b9f8e1662d3039eaf0e14dcc9776f80ac8d2311abb024e16f/papers/2026/MS-2026-0005/machine-review.md) |
| [MS-2026-0006](papers/2026/MS-2026-0006/metadata.json) | [三页书上四点共享价格的统一下界](papers/2026/MS-2026-0006/paper.pdf) | 谱几何与张量 | v1 · 预印本 | — |
| [MS-2026-0007](papers/2026/MS-2026-0007/metadata.json) | [星形目标的双误差转换与精确恢复](papers/2026/MS-2026-0007/paper.pdf) | 算术张量几何 | v1 · 预印本 | — |
| [MS-2026-0008](papers/2026/MS-2026-0008/metadata.json) | [偶数阶重叠张量的最优渐近秩界](papers/2026/MS-2026-0008/paper.pdf) | 张量渐近秩与谱几何 | v1 · 预印本 | — |
| [MS-2026-0009](papers/2026/MS-2026-0009/metadata.json) | [Erdős–Gyárfás 问题中的高围子图与圈包装](papers/2026/MS-2026-0009/paper.pdf) | 图论与组合数学 | v1 · 预印本 | — |
<!-- /catalog -->

### 算术张量几何

[04 · 四方张量的精确提取](papers/2026/MS-2026-0004/README.md) 由 Orchard contributors 署名，原稿采用 CC BY 4.0。[原稿机器评审](papers/2026/MS-2026-0004/machine-review-original.md)核对了第 1–6 页的渐近提取率和三份簇态的有限最优值。[五项稀疏矩阵补证评审](papers/2026/MS-2026-0004/machine-review.md)单独保留。[原稿的 12 个目标定理](papers/2026/MS-2026-0004/README.md#本地核验记录)已通过本地 Lean 内核重放，尚无人工评审。

### 专题 · 博弈决策的张量几何

soyo174 在[原投稿 #1](https://github.com/Alpaca233114514/meow-scholar/pull/1) 中提交了三篇研究稿，按原文顺序编号。作者署名和 AI 使用情况待补充。

1. **01 · 求解**　策略数随规模指数增长时，哪些结构仍能让我们高效求出最优响应？
2. **02 · 计价**　把计算和通信放在一起计价，所有正确方案中最低代价是多少？
3. **03 · 构造**　能否直接从博弈规则估计代价，并构造接近最优的决策网络？[v1 机器评审指出定理 9 的证明需修订](papers/2026/MS-2026-0003/machine-review.md)。

## 如何读认证记录

点击徽章查看对应版本的评审范围、意见与限制。两种评审可独立获得，也可同时显示。横线表示暂无认证记录。

| 徽章 | 获得条件 |
|---|---|
| 🤖 机器评审 | AI 或自动化评审逐项核对指定结论并通过，公开方法、证据与未覆盖范围。仅通过格式检查或编译不足以获章。 |
| 👤 人工评审 | 独立评审人署名并公开意见、作者回应及通过结论。使用 AI 辅助须披露。 |

预印本可先获得机器评审徽章。正式收录仍需人工评审和编辑决定。独立复现、Lean 验证另行记录。部分命题通过评审不代表全文已获验证。

## 参与维护

- 新稿、修订、证明和复现材料通过 PR 提交。纠错请注明编号、版本和页码。
- 运行 `python tools/check.py` 检查归档和目录。含证明时，在隔离环境中用 `python tools/check.py --lean` 核验。
- 引用论文请注明原作者、题名、编号和版本，并遵守文章所属目录中的许可声明。
