# 十顶点桥图的线图极值与张量指数

[论文 PDF](paper.pdf) · [中文证明](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/proof.zh-CN.md) · [English manuscript](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/proof.md) · [复核命令](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/README.zh-CN.md#怎样复核) · [文献版本](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/sources.zh-CN.md)

© 2026 Orchard contributors。本目录的 `paper.pdf` 与[果园固定版本](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/paper.zh-CN.pdf)逐字节相同，包含原图和整数附录，按[知识共享署名 4.0 国际许可协议（CC BY 4.0）](https://creativecommons.org/licenses/by/4.0/deed.zh-hans)提供。复用请注明 Orchard contributors、原始出处、许可链接和改动。见[署名与来源](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/NOTICE.md)。外链项目中的软件按其自身许可提供。

## 结果与边界

[Tomar 第 50 页](https://hexagonmath.org/pdf/2612.00226v8#page=50)的十顶点桥图由两份各细分一条边的四顶点完全图连接而成。其线图在正文第 2 页的约束下，最大边长和为 64/3，恰有 100 个带标号的最优距离矩阵。第 9 页的图张量推论依赖外部谱理论与矩形矩阵乘法下界。本稿按预印本提交，征求独立评审。

## 供审稿人复算

- 在[固定版果园](https://github.com/renellis-dev/orchard/tree/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b)根目录运行 `python orchard.py verify etg --full`。Python 3.10 及以上标准库即可。程序分别展开和插值，以精确算术检查三份证书，重算对称轨道与小阶分类。
- 第 12–17 页印出全部 619 行整数。如已安装 PyMuPDF，可运行 `python cases/etg/check_appendix.py`，从附录读回数字，逐项对照后重做两套验算。作者使用 PyMuPDF 1.26.7。
- [外部 Lean 工程](https://github.com/renellis-dev/orchard/tree/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/lean)用 Lean 4.19.0 和 mathlib v4.19.0，有 15 个模块。按[说明](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/README.zh-CN.md#怎样复核)构建后可重放证明。作者的[编译记录](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/checks/lean-check.txt)与[内核重放](https://github.com/renellis-dev/orchard/blob/519f1a58eafbcd5af7b57eac7aa121eaa3dc784b/cases/etg/checks/kernel-replay.txt)使用同版依赖的本地缓存。本站单文件检查不运行这个外部工程。

| 页码 | 外部形式化入口，命名空间 Orchard |
|---|---|
| 2–5 | `passes_sound`、`split_pos`、`checked`、`cell0`、`cell2`、`cell3`、`all_cells`、`local_estimate`、`half_bound` |
| 6 | `glued`、`bouquet_bound`、`attained`、`rigid`、`winner_count`、`bridge_bound`、`bridge_sharp`、`bridge_optima` |
| 7–8 | `uniform_stability`、`sharp_family` |

形式化使用放大 9 倍的实数距离，允许不同站点重合。原图与局部坐标的对应、六个自同构轨道、小阶分类、外部谱定理、张量推论和文献优先权需另核。稿件、程序、形式化、复算由同一 OpenAI Codex 助手完成，以上均为作者自查。

PDF 的 SHA-256 为 `596141194d47ead5d96ffba33344d4a0384063b7a244f6a9668057223046515f`。
