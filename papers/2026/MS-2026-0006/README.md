# 三页书上四点共享价格的统一下界

[打开论文](paper.pdf) · [原题 · Tomar，问题 10.1，第 79 页](https://hexagonmath.org/pdf/2612.00226v9#page=79) · [关键输入 · Yan 与 Gan，引理 8.2，第 29–30 页](https://hexagonmath.org/pdf/2612.05934v1#page=29)

本稿只处理原题的等高、同脚点构型。给出的下界比原题所需值多出严格大于 2/25 的余量，没有求价格的精确值。

**若只核一处，请看第 3 页引理 2。** 删除的是第三个约束。令其上阈值趋于正无穷时，文献中的凸性是否恰能给出式 (5)？两端三阈值函数为零，删前删后的差却均为 `p(3t) − p(t)`。式 (6) 在中点要减去这个量。取 t = 1 时，右侧为 0.5863 左右。

| 正文 | 可直接对照的证据 |
|---|---|
| 第 2 页，切锥与分端 | [引理 5.1](https://hexagonmath.org/pdf/2612.05934v1#page=20) 只需不增价。[引理 8.1](https://hexagonmath.org/pdf/2612.05934v1#page=28) 给出分解，不要求两端相同。 |
| 第 3 页，式 (4)–(6) | [EndPrice 与 threshold](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/Book.lean#L48-L75) 把文献输入列为假设。差值为零时直接用非负性。 |
| 第 4 页，式 (7) 与余量 | [右导数比较](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/Book.lean#L109-L137) 与[最后两步](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean/Book.lean#L146-L179)。把正端保留 Q、负端保留公共脚点得到的界作为 `split` 输入。 |

**未形式化**　谱价格、切锥、两端分解和阈值定理的适用性，以及原题中各面成本的计算。

<details>
<summary>可选复验 · 只编译本篇的 1 个模块</summary>

作者从[固定提交的证明目录](https://github.com/renellis-dev/orchard/tree/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/lean)重编译本篇所需模块，核对了 13 条引理与定理的公理报告，并用 Lean 内核重放这些模块的安全声明。这些是作者自查。本刊的单文件验证不运行这些依赖 mathlib 的证明。

要自行核对末端结论，在无凭证的隔离环境审阅源码后，从以上目录运行下列 Bash 命令。用 Lean 4.19.0，令 `LEAN_PATH` 含 mathlib v4.19.0 和其依赖的绝对编译路径（[准备方法](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/README.zh-CN.md#L68-L84)）。只需本篇所列的源文件。

```bash
set -euo pipefail
src="$PWD"
out="$(mktemp -d)"
export LEAN_PATH="$out:${LEAN_PATH:?mathlib v4.19.0 required}"
lean --version
for mod in Book; do
  lean -DwarningAsError=true --root="$src" -o "$out/$mod.olean" "$src/$mod.lean"
done
lean --stdin <<'CHECK'
import Book
#check Orchard.Book.book_bound
#print axioms Orchard.Book.book_bound
#check Orchard.Book.question_10_1
#print axioms Orchard.Book.question_10_1
CHECK
```

预期编译无警告，列出的定理只依赖 `propext`、`Classical.choice`、`Quot.sound` 的子集。本段打印命题及其公理依赖，不执行另一次内核重放。

</details>

## 来源与许可

本篇为[果园原稿](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/book.md)的中文独立改写版，新增导读、图示与核验指引。[排版源文件](source/paper.typ) 无外部包。本次使用 Python 包 `typst==0.15.2`（内置 Typst 0.15.1）及 Noto Serif SC、Noto Sans SC 字体。可在本目录重排，字体版本不同可能改变分页。

```bash
python -c "import typst; typst.compile('source/paper.typ', output='check.pdf', root='source', timestamp=1798416000)"
```

© 2026 Orchard contributors。本目录的正文、图示、排版源文件、说明与元数据采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.zh-hans)。复用请注明作者、原始出处和许可链接，标明改动。外链代码和第三方文献按各自许可提供。[AI 使用与分工](metadata.json) · [项目署名说明](https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/NOTICE.md)。
