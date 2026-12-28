# 星形目标的双误差转换与精确恢复

[打开论文](paper.pdf) · [定义 4.1，第 20 页](https://arxiv.org/pdf/2612.39031v1#page=20) · [Eto 问题 4.13，第 25 页](https://arxiv.org/pdf/2612.39031v1#page=25) · [相关工作 · Gehring 第 3 节](https://hexagonmath.org/pdf/2612.06053v1#page=3)

若目标某一方的展平秩等于其余单方秩之积，供给可为任意非零有理张量。两种转换的可行指数相同。一般目标仍未处理。

**若只核一处，请看第 4 页引理 3。** 各好块分别能张满，能否用同一批局部操作同时张满？每块选一个非零子式，所有子式都在同一组矩阵元上取值。先查乘积可同时非零，再查投影到好块后，先前为零的块是否仍为零。这一步只用线性代数。

| 正文 | 可直接对照的证据 |
|---|---|
| 第 2 页，量词与坐标 | [QModularBlock 与 QExactRate](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/RatInput.lean#L25-L54) 对应标准星形。代码取正份数，空和可补一个零像。为避免误用换基，正文式 (3) 明写整数倍。 |
| 第 3 页，式 (5) | 先定精度 c，再取高度 H。小实误差让整数行归零，整除条件再让行差归零。无需 H 小于 c。 |
| 第 5 页，指数等价 | [Round.lean 两条结论](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/Round.lean#L139-L150) 适用于标准星形。机器证明用[局部符号与置换](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/LocalGroup.lean)及[另一种覆盖](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/Action.lean)，额外倍数至多线性增长。 |

**未形式化**　一般坐标到标准星形的转换，以及本文引理 3 给出的常数倍界。第 4 页的 2 × 4 矩阵仅演示端点分开操作。

<details>
<summary>可选复验 · 只编译本篇的 13 个模块</summary>

作者从[固定提交的证明目录](https://github.com/renellis-dev/orchard/tree/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean)重编译本篇所需模块，核对了 77 条引理与定理的公理报告，并用 Lean 内核重放这些模块的安全声明。重放跳过 175 条不安全或部分定义的代码生成项。这些是作者自查。本刊的单文件验证不运行这些依赖 mathlib 的证明。

要自行核对末端结论，在无凭证的隔离环境审阅源码后，从以上目录运行下列 Bash 命令。用 Lean 4.19.0，令 `LEAN_PATH` 含 mathlib v4.19.0 和其依赖的绝对编译路径（[准备方法](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/README.zh-CN.md#L68-L84)）。只需本篇所列的源文件。

```bash
set -euo pipefail
src="$PWD"
out="$(mktemp -d)"
export LEAN_PATH="$out:${LEAN_PATH:?mathlib v4.19.0 required}"
lean --version
for mod in Cube Arithmetic Halving Recovery Stars Action TwoError LocalGroup StarTensor Rate RatInput Blocks Round; do
  lean -DwarningAsError=true --root="$src" -o "$out/$mod.olean" "$src/$mod.lean"
done
lean --stdin <<'CHECK'
import Round
#check Orchard.Cover.rational_star_rate_iff
#print axioms Orchard.Cover.rational_star_rate_iff
#check Orchard.Cover.rational_star_preorder_iff
#print axioms Orchard.Cover.rational_star_preorder_iff
CHECK
```

预期编译无警告，列出的定理只依赖 `propext`、`Classical.choice`、`Quot.sound` 的子集。本段打印命题及其公理依赖，不执行另一次内核重放。

</details>

## 来源与许可

本篇为[果园原稿](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/stars.md)的中文独立改写版，新增导读、图示与核验指引。[排版源文件](source/paper.typ) 无外部包。本次使用 Python 包 `typst==0.15.2`（内置 Typst 0.15.1）及 Noto Serif SC、Noto Sans SC 字体。可在本目录重排，字体版本不同可能改变分页。

```bash
python -c "import typst; typst.compile('source/paper.typ', output='check.pdf', root='source', timestamp=1798416000)"
```

© 2026 Orchard contributors。本目录的正文、图示、排版源文件、说明与元数据采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.zh-hans)。复用请注明作者、原始出处和许可链接，标明改动。外链代码和第三方文献按各自许可提供。[AI 使用与分工](metadata.json) · [项目署名说明](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/NOTICE.md)。
