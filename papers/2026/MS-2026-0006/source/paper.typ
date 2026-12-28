// Orchard contributors, 2026. Manuscript and typesetting source: CC BY 4.0.
// Typst 0.15.1 (Python package 0.15.2) with Noto Serif SC and Noto Sans SC. No packages or network access.
#let title = "三页书上四点共享价格的统一下界"
#let accent = rgb("006356")
#let tint = rgb("EFF7F4")
#let ink = rgb("1A2635")
#let faint = rgb("495B69")
#let rule = .55pt + rgb("BECCD1")
#let sans = "Noto Sans SC"
#let refbase = "https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/"
#let version = "MS-2026-0006    /    v1"
#let badge(body, size: 10pt, color: accent) = text(font: sans, weight: 650, size: size, fill: color, body)
#let small(body, size: 9.65pt) = text(font: sans, size: size, fill: faint, body)
#let url(u, body) = link(u, text(fill: accent, body))
#let go(lab, body) = link(lab, text(fill: accent, body))
#let orig(body) = url(refbase + "book.md", body)
#set document(title: title, author: ("Orchard contributors",), date: datetime(year: 2026, month: 12, day: 28))
#set page(paper: "a4", margin: (x: 22mm, top: 23mm, bottom: 22mm), header-ascent: 30%, footer-descent: 30%,
  header: context [
    #badge(size: 8.8pt)[果园  /  算术张量几何] #h(1fr) #small(size: 8.5pt)[三页书与共享价格]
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
  #small(size: 8.35pt)[本稿据#orig[果园研究稿 book.md（111ccdd）]改写。项目方指定研究与投稿方向，OpenAI Codex 参与文献核对、推导、写作、形式化与复验。未有人工逐项核查或独立评审记录。#url("https://creativecommons.org/licenses/by/4.0/")[许可与署名要求 ↗]]
]
#let seg(x, y, u, v, col: accent, w: 1.3pt) = place(top + left, dx: x, dy: y, line(end: (u - x, v - y), stroke: w + col))
#let dot(x, y, col: accent, radius: 3pt) = place(top + left, dx: x - radius, dy: y - radius, circle(radius: radius, fill: col))
#let tag(x, y, body) = place(top + left, dx: x, dy: y, text(size: 10pt, body))


#let tomar = "https://hexagonmath.org/pdf/2612.00226v9#page=79"
#let yg(n) = "https://hexagonmath.org/pdf/2612.05934v1#page=" + str(n)
#leadpage[谱几何　/　Tomar 问题 10.1]

*摘要*　把三个半平面沿边界粘成一本书。在每一页上，从同一个书脊点垂直向外走一个单位，再在书脊上取第四点。四点的共享价格能否控制四个三角面的总成本？我们证明能，且有统一的正余量。关键是把第三个方向造成的变化单独取出，只在两个可以精确计算的端点上求它。

#mid[
  #block(width: 450pt, height: 100pt)[
    #place(top + left, polygon(fill: rgb("EBF3F2"), (19pt, 59pt), (197pt, 59pt), (162pt, 93pt), (0pt, 93pt)))
    #place(top + left, polygon(fill: rgb("D8EAE5"), (19pt, 59pt), (197pt, 59pt), (197pt, 7pt), (19pt, 7pt)))
    #place(top + left, polygon(fill: rgb("E7EEF8"), (19pt, 59pt), (197pt, 59pt), (229pt, 30pt), (51pt, 30pt)))
    #seg(19pt,59pt,197pt,59pt,col:ink)
    #for (x,y) in ((75pt,17pt),(48pt,86pt),(99pt,37pt)){
      seg(75pt,59pt,x,y)
      dot(x,y)
    }
    #dot(75pt,59pt,col:ink)
    #dot(166pt,59pt,col:ink)
    #tag(82pt,10pt)[$P_1$]
    #tag(105pt,30pt)[$P_2$]
    #tag(54pt,80pt)[$P_3$]
    #tag(77pt,64pt)[$c$]
    #tag(163pt,64pt)[$Q$]
    #tag(119pt,46pt)[$L$]
    #place(top + left, dx: 248pt, dy: 12pt, block(width: 199pt)[
      #set par(justify: false, leading: 5pt, spacing: 7pt)
      #badge[图 1　三页书的四点构型]

      只有 $Q$ 在书脊上，$c$ 是辅助点。三条绿线分属不同的页，每两条接成一条测地线，故 $d(P_i,P_j)=2$。
    ])
  ]
]

#panel[
  #badge[定理 1　统一估计]　设 $δ$ 为任意域上该书的二元共享标签价格，按两点价格等于距离归一化。令 $L=d(c,Q)≥0$，则
  #eq(1)[$ display(δ(P_1,P_2,P_3,Q) ≥ 4/3 + C(L) > 3/4 (1+sqrt(3)+L) + 2/25,) $]
  $ C(x) = 3/2 sqrt(1+x^2) - 1/2 sqrt(x^2+1/9). $
  #url(tomar)[原题]取 $L>1/sqrt(3)$，要求的下界是右端去掉 $2/25$ 后的值。
]

== 用原文的例子检查量级
当 $L=sqrt(3)$ 时，$C(L)=3-sqrt(7)/3$。原题列出的已知下界、所需下界和式 (1) 给出的新下界依次为
$ 3 quad < quad 3/4(1+2sqrt(3)) approx 3.3481 quad < quad (13-sqrt(7))/3 approx 3.4514. $
这里没有确定 $δ$ 的精确值，也没有处理一般的四点构型。

== 先核哪一步
只看一处时，建议核对#go(<loss>)[第 3 页引理 2]。两个端点的三阈值函数都为零，如何得到中点的上界？用到的凸性只对#strong[删去一项前后的差]取平方根的倒数后成立。#go(<input>)[第 2 页]列出文献输入，#go(<end>)[第 4 页]把导数界变回价格界并核算余量。

#note[阅读前提　熟悉凸函数的右导数即可检查引理 2 之后的推理。谱几何的输入取自 Yan 与 Gan，下文逐条标明。]
#pagebreak()
= 1　哪些结论来自谱几何 <input>
设 $Π$ 是将三条半直线的原点粘合得到的三叉树，取路径距离，$e_i$ 表示第 $i$ 条射线的单位点。书为 $RR times Π$，两坐标按平方和开方计距。写 $c=(0,0)$、$P_i=(0,e_i)$、$Q=(L,0)$，且 $S=(P_1,P_2,P_3)$。书脊上的点 $(t,0)$ 在列表里简写为 $t$。

给定谱价格系统，$δ$ 记录多个点共享同一个二值标签的对数价格，即二元对角张量的价格。完整系统还给其他张量定价。下文调用这些相容价格的推论，光知道四点的六个距离并不够。#url(yg(9))[文献 B 第 2 节]与附录 A 说明，域上的价格限制到整数数组后可用其理论。

== 为什么原题右端恰是四个面成本的四分之一
每个面的成本是三点到同一中心的距离和的最小值。页上三点两两相距 2，由三角不等式相加可知成本至少为 3，取 $c$ 即达。另三面各在一个由两页拼成的平面内，投影到该平面不增距离。若 $L>1/sqrt(3)$，书脊上坐标 $1/sqrt(3)$ 的点到三顶点的方向两两成 $120°$，故距离和的梯度为零，凸性保证这里最小。成本是
$ 2 sqrt(1+1/3) + L-1/sqrt(3)=L+sqrt(3). $
所以四个面的总成本为 $3(1+sqrt(3)+L)$。下文对价格的估计本身也适用于更小的 $L$。

== 第一步　把原价换成不更大的齐次价格
以 $c$ 为基点取切锥，仍得到同一本书。由 #url(yg(20))[B，引理 5.1]，切锥上的价格 $δ_0$ 关于 $c$ 齐次，而且 $δ_0(S,Q)≤δ(S,Q)$。方向也可从凸性看出。记 $a X$ 为把整列点向 $c$ 同比缩放，$δ(a X)/a$ 随 $a>0$ 非减，取 $a$ 趋于零的极限就得到所需比较。

== 第二步　把书脊的两个方向分开
在一个选定的方向上，对非空有限列表 $U$ 定义
$ R(U) = lim_(T→infinity) (δ_0(U,-T)-T), quad E(t)=R(S,t). $
换方向时也换坐标，分别记为 $R_+$ 与 $R_-$。由 #url(yg(28))[B，引理 8.1 及其后说明]，
#eq(2)[$ display(δ_0(U)=R_+(U)+R_-(U)"," quad E(t)≥ R(t)=t.) $]
每个 $R$ 都随列表的扩张非减，沿同步测地线凸。于是 $E$ 是有限凸函数。两个方向的 $E$ 可能不同，后面会分别估计。

== 第三步　把导数写成阈值函数
暂把页上的点改为 $(x_i,r_i e_i)$，其中 $r_i>0$。由 #url(yg(29))[B，式 (8.1)]，在书脊上移动测试点 $t$ 时，$R$ 的右导数只依赖于阈值 $(t-x_i)/r_i$ 和方向。对三页记该函数为 $P_(123)$，只留两页时记为 $P_(i j)$。本题给出
#eq(3)[$ display(E'_+(t)=P_(123)(t,t,t).) $]
#note[下页固定一个方向计算。输入只有两页上的公式、加约束的单调性和删除一个约束的差值性质。没有把三页放在同一个平面里。]

#pagebreak()
= 2　为什么只要算两个端点 <loss>
== 两条输入
*一、两页的公式。*　任意两条射线构成一直线。由 #url(yg(29))[B，式 (8.3)]，两个阈值 $u,v$ 给出标量区间 $[-v,u]$，其分布函数为 $p$。因 $p(-v)=1-p(v)$，有
#eq(4)[$ display(p(u)=1/2 (1+u/sqrt(1+u^2))"," quad P_(i j)(u,v)=max{0,p(u)+p(v)-1}.) $]
为核对归一化，式 (8.3) 中的标量为 $G slash χ_2$，分子是标准正态，分母是两个独立标准正态的欧氏长度，二者独立。将三维标准正态向量归一化后，球面方向均匀，其第一坐标 $G slash sqrt(G^2+χ_2^2)$ 在 $[-1,1]$ 上均匀。这给出 (4) 中的 $p$。

增加约束使取值不增，三阈值函数非负且至多等于任一对应的二阈值函数。

*二、删去第三个约束。*　置 $D(u,v,w)=P_(12)(u,v)-P_(123)(u,v,w)≥0$。由 #url(yg(29))[B，引理 8.2] 取上阈值 $+infinity$，在端点值均为正的线段上，$D^(-1/2)$ 凸。因此
#eq(5)[$ display(D((A+B)/2) ≥ min{D(A),D(B)}.) $]
事实上，取负幂后的中点值不超过两个端点值的较大者，再取负二次幂便得到 (5)。若有端点的差值为零，(5) 直接由非负性得到。

#panel[
  #badge[引理 2　中点估计]　每个 $t≥0$ 都满足
  #eq(6)[$ display(P_(123)(t,t,t) ≤ 3p(t)-1-p(3t).) $]
]
#mid[
  #block(width: 438pt, height: 67pt)[
    #seg(58pt,31pt,380pt,31pt)
    #for x in (58pt,219pt,380pt) { dot(x,31pt) }
    #tag(27pt,8pt)[$A=(-t,3t,t)$]
    #tag(198pt,8pt)[$(t,t,t)$]
    #tag(350pt,8pt)[$B=(3t,-t,t)$]
    #tag(17pt,43pt)[第 1、3 项夹成一点]
    #tag(185pt,43pt)[比较差值 $D$]
    #tag(338pt,43pt)[第 2、3 项夹成一点]
  ]
]
*证明。*　在 $A$ 处，$P_(13)(-t,t)=0$，故 $P_(123)(A)=0$。在 $B$ 处改用 $P_(23)(-t,t)=0$，结论相同。由 (4) 和 $t≥0$，
$ D(A)=D(B)=p(-t)+p(3t)-1=p(3t)-p(t). $
在中点，$P_(12)(t,t)=2p(t)-1$。从中减去 (5) 给出的差值下界，恰得 (6)。当 $t=0$ 时三个位置重合，论证仍成立。#h(1fr)$square.stroked$

== 对照一次符号
取 $t=1$，中点的两阈值函数为 $1/sqrt(2)$。扣去的量至少为 $1/2(3/sqrt(10)-1/sqrt(2))$。因此
$ P_(123)(1,1,1)≤1/2(3/sqrt(2)-3/sqrt(10)) approx 0.5863. $
这个上界恰好等于下一页计算的 $C'(1)$。

#note[式 (5) 只用于差值 $D$。若直接对端点都为零的 $P_(123)$ 作同向比较，至多得到非负性，推不出 (6)。]

#pagebreak()
= 3　从导数回到四点价格 <end>
== 在远端固定积分常数
由 (3)、(6) 和 $C$ 的定义，当 $t≥0$ 时
$ E'_+(t)≤3p(t)-1-p(3t)= (3t)/(2sqrt(1+t^2))-t/(2sqrt(t^2+1/9)) = C'(t). $
因 $E$ 在实线上有限且凸，它在每个紧区间上绝对连续，且导数几乎处处等于右导数。在闭区间 $[x,b]$（$0≤x<b$）上积分，利用 (2) 得
#eq(7)[$ display(E(x)-C(x) ≥ E(b)-C(b) ≥ b-C(b).) $]
因 $sqrt(b^2+a)-b=a/(sqrt(b^2+a)+b)→0$，令 $b→infinity$ 可得 $E(x)≥C(x)$。这里从右向左比较，将导数的上界变成函数值的下界。

== 两端分别保留一个点
$c$ 在 $P_1 P_2$ 的测地段上。重复已有点不增价，让重复的点从 $P_1$ 移向 $P_2$，由凸性与单调性可知插入 $c$ 免费。在正向删掉 $c$，反向删掉 $Q$。由 (2) 和 (7)，
$ δ(S,Q) &≥ δ_0(S,Q,c) ≥ R_+(S,Q)+R_-(S,c) \
          &≥ C(L)+C(0) = C(L)+4/3. $

== 余量的有理数核算
置 $r=sqrt(1+L^2)$。有理化给出 $C(L)-r=4/(9(r+sqrt(L^2+1/9)))≥2/(9r)$。由算术几何平均和柯西不等式，
$ r/16+2/(9r) ≥ 1/(3sqrt(2)) > 47/200, quad 15r≥12L+9. $
将 $r$ 拆为 $15r/16+r/16$ 并用 $sqrt(3)≤26/15$，得到
$ 4/3+C(L)-3/4(1+sqrt(3)+L) > 4/3+9/16+47/200-3/4(1+26/15)=97/1200>2/25. $
定理 1 得证。#h(1fr)$square.stroked$

#v(10pt)
#refs[
  #badge[文献与核验]　#url(tomar)[A　T. S. Tomar, _Euclidean prices for tensors and graphs_, v9, p. 79, Q. 10.1.]

  #url(yg(28))[B　R. Yan 与 T. Gan, _A three-group formula for the universal asymptotic rank exponent of tensors_, v1, pp. 9, 20–21, 28–30.] 引理 8.2 中允许删除约束的极限见第 30 页。

  #url(refbase+"lean/Book.lean#L48-L76")[Book.lean] 把第 2 页的几何输入、式 (4)–(5) 的所需部分与两端拆分界列为条件。从这些前提出发检查了中点、导数比较及余量。谱几何输入仍需另核。
]
#signoff
