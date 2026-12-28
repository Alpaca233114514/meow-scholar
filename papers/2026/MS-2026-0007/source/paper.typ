// Orchard contributors, 2026. Manuscript and typesetting source: CC BY 4.0.
// Typst 0.15.1 (Python package 0.15.2) with Noto Serif SC and Noto Sans SC. No packages or network access.
#let title = "星形目标的双误差转换与精确恢复"
#let accent = rgb("345395")
#let tint = rgb("F0F4FB")
#let ink = rgb("1A2635")
#let faint = rgb("495B69")
#let rule = .55pt + rgb("BECCD1")
#let sans = "Noto Sans SC"
#let refbase = "https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/"
#let version = "MS-2026-0007    /    v1"
#let badge(body, size: 10pt, color: accent) = text(font: sans, weight: 650, size: size, fill: color, body)
#let small(body, size: 9.65pt) = text(font: sans, size: size, fill: faint, body)
#let url(u, body) = link(u, text(fill: accent, body))
#let go(lab, body) = link(lab, text(fill: accent, body))
#let orig(body) = url(refbase + "stars.md", body)
#set document(title: title, author: ("Orchard contributors",), date: datetime(year: 2026, month: 12, day: 28))
#set page(paper: "a4", margin: (x: 22mm, top: 23mm, bottom: 22mm), header-ascent: 30%, footer-descent: 30%,
  header: context [
    #badge(size: 8.8pt)[果园  /  算术张量几何] #h(1fr) #small(size: 8.5pt)[星形目标与精确恢复]
    #v(1pt)#line(length: 100%, stroke: rule)
  ],
  footer: context [
    #line(length: 100%, stroke: rule)
    #v(1pt)#small(size: 8.1pt)[#version   ·   预印本] #h(1fr)
    #small(size: 8.1pt)[Orchard contributors   ·   CC BY 4.0] #h(1fr)
    #badge(size: 9pt)[#counter(page).display("1 / 1", both: true)]
  ])
#set text(font: ("Libertinus Serif", "Noto Serif SC"), size: 11.55pt, lang: "zh", region: "CN", fill: ink)
#set par(justify: true, leading: .76em, spacing: 1.08em)
#set math.equation(numbering: none)
#show math.equation.where(block: true): set block(above: .77em, below: .77em)
#show heading.where(level: 1): it => block(above: 0pt, below: 13pt)[#badge(size: 17.2pt, color: ink)[#it.body]]
#show heading.where(level: 2): it => block(above: 16pt, below: 7.4pt)[#badge(size: 12pt)[#it.body]]
#show strong: it => badge(size: 11pt, color: ink)[#it.body]
#let leadpage(lead) = [
  #badge(size: 10.2pt)[#lead]
  #v(5pt)
  #text(size: 22pt, font: sans, weight: 720)[#title]
  #v(4pt)
  #small[Orchard contributors　·　2026 年 12 月 28 日　·　预印本 v1]
  #v(7pt)
]
#let panel(body) = block(width: 100%, fill: tint, stroke: (left: 2pt + accent), inset: (x: 12pt, y: 10pt), above: 11pt, below: 12pt, breakable: false, body)
#let mid(body) = block(width: 100%, inset: (y: 2pt), align(center, body))
#let note(body) = block(above: 8pt, below: 8pt, width: 100%)[
  #set par(leading: 5.5pt, justify: false)
  #small[#body]
]
#let eq(n, body) = block(above: 8pt, below: 8pt, width: 100%, breakable: false)[
  #grid(columns: (1fr, auto, 1fr), align: (left, center + horizon, right + horizon), [], [#body], [#small(size: 9pt)[(#n)]])
]
#let refs(body) = block(width: 100%, above: 6pt)[
  #set par(leading: .49em, spacing: .57em, justify: false)
  #set text(size: 9.45pt)
  #body
]
#let signoff = [
  #v(1fr)
  #line(length: 100%, stroke: rule)
  #set par(leading: 4pt, justify: false)
  #small(size: 8.35pt)[本稿据#orig[果园研究稿 stars.md（111ccdd）]改写。项目方指定研究与投稿方向，OpenAI Codex 参与文献核对、推导、写作、形式化与复验。未有人工逐项核查或独立评审记录。#url("https://creativecommons.org/licenses/by/4.0/")[许可与署名要求 ↗]]
]
#let seg(x, y, u, v, col: accent, w: 1.3pt) = place(top + left, dx: x, dy: y, line(end: (u - x, v - y), stroke: w + col))
#let dot(x, y, col: accent, radius: 3pt) = place(top + left, dx: x - radius, dy: y - radius, circle(radius: radius, fill: col))
#let tag(x, y, body) = place(top + left, dx: x, dy: y, text(size: 10pt, body))


#let eto(n) = "https://arxiv.org/pdf/2612.39031v1#page=" + str(n)
#let geh = "https://hexagonmath.org/pdf/2612.06053v1#page=3"
#let rank = math.op("rank")
#leadpage[有理张量　/　Eto 问题 4.13 的一个特例]

*摘要*　用许多份给定张量合成目标张量时，同时允许小的实误差和能被高次幂整除的误差，会不会节省指数级的份数？若目标的某一方能完整记录其余各方的坐标，我们证明不会。供给可以是任意非零有理张量。证明先用整数计数保住固定比例的秩，再让其余各方分别变换，把整个行空间补齐。

#mid[
  #block(width: 451pt, height: 105pt)[
    #seg(78pt,41pt,28pt,83pt,w:1.5pt)
    #seg(78pt,41pt,128pt,83pt,w:1.5pt)
    #place(top + left,dx:45pt,dy:6pt,block(width:66pt,height:35pt,radius:3pt,fill:tint,inset:5pt,align(center+horizon)[中心 $(i,j)$]))
    #for (x,l) in ((3pt,[$i$]),(103pt,[$j$])){
      place(top + left,dx:x,dy:70pt,block(width:50pt,height:28pt,radius:3pt,fill:tint,inset:3pt,align(center+horizon)[端点 #l]))
    }
    #place(top + left, dx: 181pt, dy: 3pt, block(width: 260pt)[
      #set par(justify:false, leading: 6pt, spacing: 8pt)
      #badge[例　两个独立的二值标签]

      对 $i,j in {0,1}$，中心读整对，两个端点各读一位。以 $(00,01,10,11)$ 排序，中心对端点的展平矩阵恰为 $I_4$，三方秩为 $(4,2,2)$。
    ])
  ]
]

#panel[
  #badge[定理 1　任意供给的星形目标]　设 $X,Y$ 为非零、有限维、同为 $k≥3$ 方的有理张量。写 $r_i$ 为 $X$ 把第 $i$ 方展为行、其余方展为列时的矩阵秩。若重排后
  #eq(1)[$ display(r_1=product_(i=2)^k r_i,) $]
  则对每个 $γ≥0$，从 $Y$ 到 $X$ 的双误差转换与精确转换在指数 $γ$ 下等价。特别地，#box[$γ=0$] 时，#url(eto(25))[Eto 问题 4.13] 中的两种渐近序在这些张量对上相同。
]

== 适用范围
#url(geh)[Gehring 的两个三方案例]分别要求一侧三个展平秩都至多为 2，或目标为对角张量且供给有紧支撑。这里允许任意方数 $k≥3$，条件只施加在目标上。

三方共享同一个二值标签的对角张量，其单方秩为 $(2,2,2)$，不满足 (1)。本文不解决一般目标，也不控制恢复后有理矩阵的高度或构造时间。

== 建议核对的一步
#go(<fill>)[第 4 页引理 3]是纯线性代数问题，可以直接读。每一块各有一组能张满的变换，怎样保证一组变换同时适用于所有好块？若关心两种误差能否同时处理，请看#go(<count>)[第 3 页式 (5)]。精度先选，高度随后才给出。

#note[阅读路线　#go(<def>)[第 2 页]给定义与坐标变换。#go(<count>)[第 3 页]和#go(<fill>)[第 4 页]分别处理秩和局部操作。#go(<last>)[第 5 页]把两者拼起来，并证明反向蕴含。]

#pagebreak()
= 1　定义与坐标变换 <def>
#set par(leading: .93em, spacing: 1.35em)
记 $T^n=T^(⊗ n)$，把 $n$ 份中属于同一方的坐标合并。局部算子的幂也指张量幂。一次局部操作是各方各做一个线性映射。用 $J$ 份供给得到的张量记为
$ P=sum_(j=1)^J (M_(1j) ⊗ dots.c ⊗ M_(k j)) Y^n. $
这等同于对 $J$ 份 $Y^n$ 的直和做一次局部操作。按直和的公共标签拆开各方矩阵的列，即得到上式。$norm(·)_infinity$ 始终指元素绝对值的最大值。

== 指数 $γ$ 可行的含义
*精确。*　对每个 $ε>0$，对所有充分大的 $n$，存在有理局部矩阵，使 $X^n=P$ 且 $0≤J≤2^((γ+ε)n)$。

*双误差。*　对每个 $ε>0$ 和每个整数 $c≥1$，存在整数 $H≥0$ 与 $n_0$，使每个 $n≥n_0$ 都能用同样的份数上界做到
#eq(2)[$ display(X^n=P+2^(c n) Z+L"," quad Z "为整张量""," quad norm(L)_infinity≤2^(-c n).) $]
每个 $M_(i j)$ 的元素是二进制有理数，约分后的分母与绝对值均不超过 $2^(H n)$。这是 #url(eto(20))[Eto 定义 4.1] 在份数指数上加 $γ$。当 $γ=0$ 时，精确条件等同于渐近限制，见#url(eto(24))[该文命题 4.12 前的说明]。

#panel[
  #badge[量词顺序]　$∀ ε>0 quad ∀ c≥1 quad ∃ H,n_0 quad ∀ n≥n_0 quad ∃ J,M_(i j),Z,L.$

  $H$ 可依赖于 $ε,c$，须对整个尾段通用。$J=0$ 表示空和。下页的单射将自动排除所选精度下的空和。
]

== 从秩条件得到一个单位矩阵
把 $X$ 的各方压到对应单方展平的列空间，维数为 $r_i$。这些空间有有理基，取基的左逆作压缩即可。逐方先压缩再还原都固定 $X$，因为该方的每根纤维都在这个列空间中。置 $D=product_(i>1)r_i$，由 (1) 得压缩后的中心展平为满秩的 $D times D$ 矩阵。只在中心乘逆矩阵，就得到标准星形张量
$ S=sum_(j_2,…,j_k) e_((j_2,…,j_k)) ⊗ e_(j_2) ⊗ dots.c ⊗ e_(j_k), quad 1≤j_i≤r_i. $
为正向的各方矩阵分别清分母，得到整数局部乘积 $A$ 与正整数 $s$。反向变换仍为有理局部乘积 $B$。于是
#eq(3)[$ display(A X=s S"," quad B S=X.) $]
#note[用整数矩阵 $A$ 处理 (2) 才能直接保持整除性。不能先假定任意有理换基都保持同一幂次、同一精度的模转换。]

#pagebreak()
= 2　两个误差如何共同给出秩下界 <count>
固定 $ε>0$，用双误差条件中的余量 $ε/2$。取 $C≥1$ 不小于 $A$ 的最大绝对行和，先选整数 $c$ 满足 #box[$2^c>max{2D C,2s}$]，再从定义取得 $H$。对每个足够大的 $n$，将 $A^n$ 作用于 (2)，按中心和其余端点展成矩阵。由 (3)，
#eq(4)[$ display(s^n I_N=P'+2^(c n) Z'+L'"," quad N=D^n"," quad norm(L')_infinity≤C^n 2^(-c n).) $]
这里 $P'$ 来自 $A^n P$，$Z'$ 是整矩阵。行和上界来自张量积下最大绝对行和的乘法性。

#panel[
  #badge[引理 2　算术秩估计]　存在与 $n$ 无关的正整数 $t$，使 $rank_(QQ) P' ≥ N/t$。允许高度系数 $H$ 大于精度参数 $c$。
]

== 先把分母统一
取 $Y$ 的公共正分母 $d$，则 $Q=d^n 2^(k H n) P'$ 为整矩阵。设 $M$ 为 $Y$ 的坐标总数，取整数 #box[$g≥γ+ε/2$]。每个局部矩阵用 $2^(H n)$ 清分母后，其元素绝对值至多为 $2^(2H n)$。每个像的每个坐标至多对 $M^n$ 项求和，故 $norm(Q)_infinity≤2^(b n)$。这里可以固定一个整数 $b≥0$，使
$ 2^b ≥ C 2^g M max{1,norm(d Y)_infinity} 2^(2 k H). $
注意 $b$ 可以依赖 $H$，但 $c$ 已经选好。

== 小整数行不能相撞
选 $Q$ 的 $r$ 根列作列空间的基。把 $v in {0,…,2^n-1}^N$ 送到它与这 $r$ 列的内积。若两行像相同，行差 $w$ 满足 $w P'=0$ 和 $norm(w)_infinity<2^n$。左乘 (4) 得
#eq(5)[$ display(s^n w-2^(c n) w Z'= w L'"," quad norm(w L')_infinity < (2D C / 2^c)^n < 1.) $]
上界用到了每个内积仅有 $N$ 项。左侧逐项为整数，所以两侧全为零。再用 #box[$norm(s^n w)_infinity<(2s)^n<2^(c n)$]，可见 $s^n w$ 每项都被 $2^(c n)$ 整除又都比它小，只能 $w=0$。

== 数一遍单射两边的大小
置 $a=ceil(log_2 D)$、$t=a+b+3$。每个内积是绝对值至多 $2^((a+1+b)n)$ 的整数，故有至多 #box[$2·2^((a+1+b)n)+1≤2^(t n)$] 种取值。比较单射两边的大小，
$ underbrace((2^n)^N,"可选的整数行数") ≤ underbrace((2^(t n))^r,"内积列表数的上界") quad ⇒ quad r≥N/t. $
这就证明了引理 2。#h(1fr)$square.stroked$

#note[为什么每个坐标用 $2^n$ 个取值？只用 0 和 1，左侧就变成 $2^N$，所得秩下界会损失一个 $n$ 因子。这里让每个坐标也携带 $n$ 位，得到的秩比例就与幂次无关。]
#pagebreak()
#set par(leading: .78em, spacing: 1.15em)
= 3　端点各自操作，也能补齐行空间 <fill>
#panel[
  #badge[引理 3　乘积映射覆盖]　设 $V=V_1 ⊗ dots.c ⊗ V_ℓ$，各因子是非零有限维有理空间。若 $U subset.eq V$ 是子空间，且 $dim U ≥ (dim V)/t$，其中 $t$ 为正整数，则至多
  #eq(6)[$ display(K_ℓ(t)=2^(ℓ(ℓ+1)/2)t^ℓ) $]
  个形如 $G_1 ⊗ dots.c ⊗ G_ℓ$ 的自映射就能使 $U$ 的这些像共同张成 $V$。
]

*证明。*　对因子数 $ℓ$ 归纳。无因子时 $V=QQ$，断言显然。写 $V=V_1⊗ W$，$m=dim V_1$、$b=dim W$。按第一因子的基分成 $m$ 个块，每块是 $W$。

== 找到足够多的大块
令 $U_i$ 为 $U$ 中前 $i-1$ 块全零的向量投到第 $i$ 块所成的空间。该次投影的核恰是前 $i$ 块全零的部分，故 $sum_i dim U_i=dim U$。称 $dim U_i≥b/(2t)$ 的块为好块。若好块有 $q$ 个，则
$ (m b)/t ≤ dim U ≤ q b+(m b)/(2t), quad q≥m/(2t). $

== 为什么不必为每块另开一批变换
固定好块 $i$，归纳给出 $K_(ℓ-1)(2t)$ 个作用于 $W$ 的乘积映射，使 $U_i$ 的像张满 $W$。不足时重复。现在让这批映射的所有局部矩阵元成为#strong[同一组不定元]。把 $U_i$ 的基在各映射下的像排成列，有一个 $b$ 阶子式 $p_i$ 在刚才的选取下非零。

每个 $p_i$ 因而都是非零多项式。它们的有限乘积仍非零，而 $QQ$ 无限，故有一组有理取值令乘积非零。于是所有好块可共用同一批映射。若 $W=QQ$，直接取恒等即可。

== 按块三角形拼合
把这批映射用于 $W$，第一因子上投影到好块坐标。每个好块可取 $b$ 个像向量，它们在该块独立，在更早的块全为零。按块排列便得到分块三角基，张满好块直和。再仅在第一因子上，把 $q$ 个好坐标分批送到全部 $m$ 个基方向。至多需 $ceil(m/q)≤2t$ 批。复合后的映射数至多为 #box[$2t K_(ℓ-1)(2t)=K_ℓ(t)$]。#h(1fr)$square.stroked$

== 可以手算的两端点例子
沿用首页顺序。若行空间由 $e_(00),e_(11)$ 张成，保留这两行，再只交换第二个端点的 0、1。令 $F$ 为交换矩阵，则
$ U_0=mat(1,0,0,0;0,0,0,1), quad U_0(I_2⊗F)=mat(0,1,0,0;0,0,1,0). $
纵向叠放得到四行互异的置换矩阵。这里只演示“分别行动”的含义，引理 3 不要求原空间由坐标向量张成。

#pagebreak()
= 4　恢复原目标与反向转换 <last>
== 从双误差到精确等式
在 (4) 中，把 $P'$ 的行空间看成端点空间的子空间。由引理 2、3，存在 $h≤K_(k-1)(t)$ 个端点乘积矩阵 $G_j$，使矩阵 $P' G_j$ 纵向叠放后满列秩。取有理左逆，按列分成 $H_1,…,H_h$，就有
#eq(7)[$ display(mat(H_1,…,H_h) mat(P' G_1;dots.v;P' G_h) = sum_(j=1)^h H_j P' G_j=I_N.) $]
$H_j$ 只作用于中心，右乘 $G_j$ 对应各端点分别作用转置矩阵。每个 $P'$ 来自 $J$ 个局部像，把它们展开，再作用 $B^n$，精确得到 $X^n$。记同一幂次所需的精确份数为 $J_("ex")$，则
$ J_("ex") ≤ K_(k-1)(t) J ≤ K_(k-1)(t) 2^((γ+ε/2)n) ≤ 2^((γ+ε)n). $
最后一步对所有足够大的 $n$ 成立，只用 $t,k$ 在固定余量后不随 $n$ 变化。

== 从精确等式到双误差
此向不需要秩条件。固定 $ε,c$，取精确条件的起始长度 $n_0≥1$。只选长度 $n_0,…,2n_0-1$ 的各一份表达式。对每个长度，按方把全部项的分母统一清掉，以整数局部矩阵得到 $s_n X^n$，其中 $s_n$ 为正整数。

每个 $n≥n_0$ 都可拆成若干 $n_0$ 和一个 $n_0$ 到 $2n_0-1$ 的块。将这些表达式作张量积。份数相乘，仍满足上界。因基本块有限，存在固定整数 $u≥0$，使比例因子 $s_n$ 及所得整数矩阵各元素的绝对值均至多为 $2^(u n)$。

取整数 $v≥0$ 使 $norm(X)_infinity≤2^v$。置 $H=u+v+c$，$q=2^(H n)$。只把每项的中心矩阵乘以同一个二进制有理数
$ λ_n=floor(q/s_n)/q. $
因为 $0≤λ_n≤1$ 且 $H≥u$，绝对值和分母都满足高度界，且总误差至多为
$ (q-s_n floor(q/s_n))/q norm(X)_infinity^n ≤ 2^((u+v-H)n) = 2^(-c n). $
可取 $Z=0$，定理 1 得证。#h(1fr)$square.stroked$

#v(13pt)
#refs[
  #badge[文献与核验]　#url(eto(25))[T. Eto, _The Integers We Thought We Knew_, arXiv:2612.39031v1, pp. 20, 24–25.] 零指数下由精确到双误差的方向见命题 4.12。

#url(geh)[D. Gehring, _Two cases of Eto’s Question 4.7_, 2612.06053v1, §3] 使用相关的小整数向量方法。旧编号 4.7 对应这里的 4.13。

  #url(refbase+"lean/Round.lean#L139-L150")[Round.lean] 验证标准星形目标的指数等价，使用局部群作用，额外倍数至多随 $n$ 线性增长。本文的换基与引理 3 的常数界由纸面证明给出。
]
#signoff
