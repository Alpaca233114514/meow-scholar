# 偶数阶重叠张量的最优渐近秩界

[打开论文](paper.pdf) · [原猜想与取等构造 · Singh 第 1 页](https://hexagonmath.org/pdf/2612.07882v1#page=1) · [谱归约 · 命题 3](https://hexagonmath.org/pdf/2612.07882v1#page=2)

本稿给出偶数方数至少为 18 时的上界。取等构造归原作者。没有解决四至十六方的一般情形，也没有断言 18 是最小门槛。

**若只核一处，请看第 4 页表 1 至第 5 页式 (11)。** 可暂把引理 3 当作输入。十八方时，外侧每半的 8 项中有一个直径端点，只有 7 项有误差。按式 (9) 的次序，四个系数应为 `63, 56, 56, 63`。用 `56 = 63 − 7` 解释式 (11) 的两处减项。若两个中心重合，仍按删去的序号计数。

| 正文 | 可直接对照的证据 |
|---|---|
| 第 2–3 页，外部输入 | [Zhou 引理 3.2](https://arxiv.org/pdf/2611.38525v3#page=48)、[Alman 等引理 5.2](https://hexagonmath.org/pdf/2611.01211v1#page=10)、[引理 7.2](https://hexagonmath.org/pdf/2611.01211v1#page=17)。半周长界只用于切三角形。每个位置可另取三角形。 |
| 第 4–5 页，计数 | [排序和并列处理](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FaceOrder.lean#L37-L91)、[临界余项](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FaceSum.lean#L29-L60)、[遍历全部删点](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FaceSum.lean#L116)。 |
| 第 6–7 页，单点估计 | [FaceSite](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FaceSite.lean#L61) 和 [FacePath](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FacePath.lean) 负责分配位置及延拓。[Diameter](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FaceScale.lean#L92-L112) 列出全部输入，[overlapping](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/FaceScale.lean#L132) 给出归一化结论。 |

**未形式化**　谱点到几何输入的推导、引理 2 的几何依据、价格等于直径的退化情形，以及返回渐近秩的步骤。

<details>
<summary>可选复验 · 只编译本篇的 6 个模块</summary>

作者从[固定提交的证明目录](https://github.com/renellis-dev/orchard/tree/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean)重编译本篇所需模块，核对了 41 条引理与定理的公理报告，并用 Lean 内核重放这些模块的安全声明。这些是作者自查。本刊的单文件验证不运行这些依赖 mathlib 的证明。

要自行核对末端结论，在无凭证的隔离环境审阅源码后，从以上目录运行下列 Bash 命令。用 Lean 4.19.0，令 `LEAN_PATH` 含 mathlib v4.19.0 和其依赖的绝对编译路径（[准备方法](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/README.zh-CN.md#L68-L84)）。只需本篇所列的源文件。

```bash
set -euo pipefail
src="$PWD"
out="$(mktemp -d)"
export LEAN_PATH="$out:${LEAN_PATH:?mathlib v4.19.0 required}"
lean --version
for mod in FaceSum FaceAxis FaceSite FacePath FaceOrder FaceScale; do
  lean -DwarningAsError=true --root="$src" -o "$out/$mod.olean" "$src/$mod.lean"
done
lean --stdin <<'CHECK'
import FaceScale
#check Orchard.Faces.overlapping
#print axioms Orchard.Faces.overlapping
CHECK
```

预期编译无警告，列出的定理只依赖 `propext`、`Classical.choice`、`Quot.sound` 的子集。本段打印命题及其公理依赖，不执行另一次内核重放。

</details>

## 来源与许可

本篇为[果园原稿](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/overlap.md)的中文独立改写版，新增导读、图示与核验指引。[排版源文件](source/paper.typ) 无外部包。本次使用 Python 包 `typst==0.15.2`（内置 Typst 0.15.1）及 Noto Serif SC、Noto Sans SC 字体。可在本目录重排，字体版本不同可能改变分页。

```bash
python -c "import typst; typst.compile('source/paper.typ', output='check.pdf', root='source', timestamp=1798416000)"
```

© 2026 Orchard contributors。本目录的正文、图示、排版源文件、说明与元数据采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.zh-hans)。复用请注明作者、原始出处和许可链接，标明改动。外链代码和第三方文献按各自许可提供。[AI 使用与分工](metadata.json) · [项目署名说明](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/NOTICE.md)。
