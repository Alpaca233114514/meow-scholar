// Orchard contributors, 2026. Manuscript and typesetting source: CC BY 4.0.
// Typst 0.15.1 (Python package 0.15.2) with Noto Serif SC and Noto Sans SC. No packages or network access.
#let title = "偶数阶重叠张量的最优渐近秩界"
#let accent = rgb("793E29")
#let tint = rgb("FAF3EE")
#let ink = rgb("1A2635")
#let faint = rgb("495B69")
#let rule = .55pt + rgb("BECCD1")
#let sans = "Noto Sans SC"
#let refbase = "https://github.com/renellis-dev/orchard/blob/111ccdd0cc49cba3f86a03650331382d26d48b46/cases/atg/2026-12-28/"
#let version = "MS-2026-0008    /    v1"
#let badge(body, size: 10pt, color: accent) = text(font: sans, weight: 650, size: size, fill: color, body)
#let small(body, size: 9.65pt) = text(font: sans, size: size, fill: faint, body)
#let url(u, body) = link(u, text(fill: accent, body))
#let go(lab, body) = link(lab, text(fill: accent, body))
#let orig(body) = url(refbase + "overlap.md", body)
#set document(title: title, author: ("Orchard contributors",), date: datetime(year: 2026, month: 12, day: 28))
#set page(paper: "a4", margin: (x: 22mm, top: 23mm, bottom: 22mm), header-ascent: 30%, footer-descent: 30%,
  header: context [
    #badge(size: 8.8pt)[果园  /  算术张量几何] #h(1fr) #small(size: 8.5pt)[重叠张量与两个中心]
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
  #small(size: 8.35pt)[本稿据#orig[果园研究稿 overlap.md（111ccdd）]改写。项目方指定研究与投稿方向，OpenAI Codex 参与文献核对、推导、写作、形式化与复验。未有人工逐项核查或独立评审记录。#url("https://creativecommons.org/licenses/by/4.0/")[许可与署名要求 ↗]]
]
#let seg(x, y, u, v, col: accent, w: 1.3pt) = place(top + left, dx: x, dy: y, line(end: (u - x, v - y), stroke: w + col))
#let dot(x, y, col: accent, radius: 3pt) = place(top + left, dx: x - radius, dy: y - radius, circle(radius: radius, fill: col))
#let tag(x, y, body) = place(top + left, dx: x, dy: y, text(size: 10pt, body))


#let sing(n) = "https://hexagonmath.org/pdf/2612.07882v1#page="+str(n)
#let zhou(n) = "https://arxiv.org/pdf/2611.38525v3#page="+str(n)
#let liu = "https://hexagonmath.org/pdf/2611.00972v1#page=5"
#let amv(n) = "https://hexagonmath.org/pdf/2611.01211v1#page="+str(n)
#let cat = [CAT(0)]
#leadpage[谱几何　/　Singh 猜想 1 在至少十八方时的证明]

*摘要*　在 $2m$ 方中，每次略去一方，在其余各方上放一个任意张量。把所有张量按方相乘时，每个因子的最坏情形能否同时出现？我们在 $m≥9$ 时证明 Singh 猜想的联合上界。与 Singh 的下界构造合用，这给出所有域上的精确最坏值。关键是对全部删点只排序一次，再交替使用两个中心。

#panel[
  #badge[定理 1]　任取域、整数 $m≥9$ 与 $D≥2$。对每个 $i=1,…,2m$，令 $T_(-i)$ 是除第 $i$ 方外各方上的张量，活跃指标维数至多为 $D$，在缺席方补一维指标。则
  #eq(1)[$ display(tilde(R)(T_(-1) ⊠ dots.c ⊠ T_(-2m)) ≤ D^(2m(m-1)).) $]
  对任意给定的域与整数 $m,D$，都有取等例。$⊠$ 按方合并指标，不做求和。$tilde(R)(T)$ 是 $T$ 的 $q$ 次逐方幂的普通张量秩开 $q$ 次根后，令 $q→infinity$ 的极限。
]

== 先看十八方
在 $m=9$ 时，指数为 $2·9·8=144$。固定一个谱点后，每个因子的上界由其余 17 个站点到一个中心的距离和决定。图中圆点按分配到直径上的位置排序，横向间隔只表示次序。

#mid[
  #block(width: 454pt, height: 98pt)[
    #seg(14pt,47pt,439pt,47pt,col:rgb("90A1AA"),w:.9pt)
    #for i in range(18) {
      let x = 14pt + i*25pt
      dot(x,47pt,col: if (i==8 or i==9) {accent} else {ink},radius: if (i==8 or i==9) {4.7pt} else {2.6pt})
      if i in (0,1,7,8,9,10,16,17){ tag(x - 4.1pt,57pt)[#(i+1)] }
    }
    #seg(214pt,45pt,214pt,25pt,w:.8pt)
    #seg(239pt,45pt,239pt,25pt,w:.8pt)
    #tag(191pt,8pt)[$a=v_9$]
    #tag(233pt,8pt)[$b=v_10$]
    #tag(46pt,79pt)[删左侧一项，用中心 $b$]
    #tag(306pt,79pt)[删右侧一项，用中心 $a$]
  ]
]
一个左侧点被计入 $a$ 的费用 9 次、$b$ 的费用 8 次。把两者都放大到 9 次会丢掉关键信息。#go(<nine>)[第 5 页]只需保留这个次数差，就能完成临界估计。

== 两种独立的审读入口
*核对计数*　可以先接受#go(<order>)[第 4 页引理 3]，直接从表 1 复算第 5 页的两个 72。无须先读切锥。

*核对几何*　#go(<tan>)[第 3 页引理 2]只对每个位置分别取切三角形。#go(<gate>)[第 6 页]和#go(<err>)[第 7 页]证明引理 3。#go(<reduce>)[第 2 页]解释为什么几何不等式就够了。

#note[范围　#url(sing(1))[原猜想]从四方开始。本文没有解决四至十六方的一般情形，也没有证明十八是最小门槛。]

#pagebreak()
= 1　把所有因子放在同一个谱点上 <reduce>
#set par(leading: .87em, spacing: 1.25em)
== 从张量到距离
只需考虑所有因子非零的情形。固定归一化谱点 $φ$，即对直和可加、对逐方积可乘、对限制单调且在单位张量上归一的评价。由 #url(zhou(55))[Zhou 定理 3.15]，对应的站点 $x_1,…,x_(2m)$ 在一个完备测地 #cat 空间中，允许站点重合。记距离为 $ρ$，二元公共标签的对数价格为 $Δ$，在标准单位下 $Δ=1$。写
#eq(2)[$ display(F_i = inf_z sum_(j≠i) ρ(x_j,z)"," quad B=sum_i F_i.) $]
我们将证明与单位选择无关的几何不等式
#eq(3)[$ display(B≤2m(m-1)Δ.) $]
按 #url(sing(2))[Singh 命题 3] 的上界方向，标准单位下 $log_2 φ(T_(-i))≤F_i log_2 D$。具体地，#url(zhou(59))[Zhou 定理 3.23] 的格式容量在缺席方取预算 0、其余方取 1，所得中位成本正是 $F_i$。对因子取 $q$ 次幂，活跃维数至多 $2^N$，其中 $N=ceil(q log_2 D)$。容量给出 $q log_2 φ(T_(-i))≤N F_i$，除以 $q$ 后取极限即可。

对#strong[同一个] $φ$ 相加，再由 #url(zhou(25))[Zhou 定理 2.15] 对谱点取最大值，就由 (3) 得到 (1)。因此可以为各个 $F_i$ 选不同的试验中心，但所有站点和距离要共用。

== 直径恰等于价格的情形
取站点 $A,B_0$ 实现直径 $d$。对任意非负权重 $b_i$，#url(zhou(48))[Zhou 引理 3.2] 给出
#eq(4)[$ display(sum_(i<j) b_i b_j ρ(x_i,x_j) ≤ Δ/4 (sum_i b_i)^2.) $]
这里的因子 $1/4$ 来自二次型中的两次计数。展开 $b^⊤(Δ J-2P)b≥0$，其中 $J$ 是全 1 矩阵， #box[$P_(i j)=ρ(x_i,x_j)$]，同一对的距离同时出现在 $(i,j)$ 和 $(j,i)$。

只给两端各放单位权重即得 $d≤Δ$。若 $d=0$，结论显然。若 $Δ=d>0$，对两端及任一站点 $x$ 取权 $1,1,2v$。令 $p=ρ(x,A),q=ρ(x,B_0)$，有 $d+2v(p+q)≤d(1+v)^2$。对 $v>0$ 消去常数并除以 $2v$，再令 $v$ 从右趋零，得 #box[$p+q≤d$]，故每点都在直径段上。每次删点后选中位数，两边配成 $m-1$ 对，每对费用至多 $d$，即得 (3)。

== 取等例来自原文
将各方平分，在每个面内跨两侧配成 $m-1$ 对，每对放一个 $D$ 阶单位矩阵，余下的一方放非零向量。此公共切分上的矩阵秩为 $D^(2m(m-1))$，各次幂亦按幂增长，见 #url(sing(1))[Singh 命题 2]。新证明所需的是上界。

#pagebreak()
= 2　直径上的局部比较与两个短区间 <tan>
以下设 $Δ>d>0$，改用 $Δ-d$ 为长度与价格单位，仍记直径为 $d$，于是 $Δ=d+1$。令 $γ(h)$ 是直径段上距 $A$ 为 $h$ 的点，$f(h)=ρ(x,γ(h))$，沿用 $p,q$ 表示 $x$ 到两端的距离。

#panel[
  #badge[引理 2　逐点切三角形]　每个 $0≤h≤d$ 都存在 $0≤p'≤p$、$0≤q'≤q$，使
  #eq(5)[$ display(p'+q'≤d+2"," quad f(h)^2=(1-h/d)(p')^2+h/d (q')^2-h(d-h).) $]
]
*证明。*　在 $0<h<d$、$f(h)>0$ 且 $f$ 可微处取切锥。指向两端的向量反向，长为 $h,d-h$。由距离的第一变分公式，指向 $x$ 的向量与它们的夹角余弦互为相反数，故两角之和为 $π$。若两角均正，方向空间中相应的两条短弧首尾相接，长为 $π$，恰等于两端方向间的距离，故为等距弧。它的锥是欧氏半平面。若一角为零，三点共线。

令 $p',q'$ 为切锥中第三个向量端点到另两端点的距离。对数映射缩短或保持距离。由 #url(amv(10))[Alman 等引理 5.2] 和同步凸性，切锥的三点价格不超过原三点价格，故至多为 $Δ$。由#url(amv(17))[同文引理 7.2]，半平面内三点价格至少为其归一化平均宽度。对平面三角形，这恰是半周长（#url(amv(8))[第 8 页]）。共线时取极端两点即可。故 $d+p'+q'≤2Δ$。欧氏平方距离恒等式即给 (5)。

注意这里用的是切三角形的半周长，原三角形可以有分叉。$f(h)=0$ 时取 #box[$p'=h,q'=d-h$]。其余位置由凸函数的可微点逼近，取有界二元组的收敛子列即可。#h(1fr)$square.stroked$

== 若 $d≤7$，所有删点共用重心
取均匀重心 $z$。令 $N=2m$，$z_i=ρ(x_i,z)$。#cat 方差不等式给出 $sum_i z_i^2+N z_j^2 ≤ sum_i ρ(x_i,x_j)^2$。对 $j$ 求和，再用柯西、直径和 (4)，得
$ (sum_i z_i)^2 ≤ N sum_i z_i^2 ≤ sum_(i<j)ρ(x_i,x_j)^2 ≤ m^2 d(d+1). $
故 $B≤(2m-1)m sqrt(d(d+1))$。因 $d/(d+1)≤7/8<(16/17)^2≤((2m-2)/(2m-1))^2$，得到 (3)。

== 若 $7≤d≤8$，所有删点共用直径中点
(5) 中 $p',q'≤d$ 且和至多 $d+2$，故平方和至多 $d^2+4$（补足和再取端点）。两直径端点费用合为 $d$，于是 $B≤(2m-1)[d+(m-1)sqrt(d^2+8)]$。平方可验 $sqrt(d^2+8)≤1+15d/16$，因为 #box[$31d^2-480d+1792$] 凸且两端均负。整理所需的 (3) 即
$ d/(m-1)+(2-1/m)(sqrt(d^2+8)-d) ≤ d/8+2(1-d/16)=2. $
#pagebreak()
= 3　只排一次序，删点后换中心 <order>
现在 $d≥8$。令 $λ=15/4$，$I=[λ,d-λ]$，$α=8/17$，$K=169/68=17/4-α λ$。定义
$ ϕ(h)=sqrt(h^2+4(1-h/d)), quad g(h)=ϕ(h)-h, quad G(h)=g(h)+g(d-h). $
在 $[0,d]$ 上 $g≥0$。先列单点所需的全部界，证明留在#go(<gate>)[第 6–7 页]。

#panel[
  #badge[引理 3　单点位置]　每个站点可分配一个 $v in I$，令 $r=min{v,d-v}$，则
  #eq(6)[$ display(f(h)≤cases(h+g(h) & quad "当" v≤h≤d,d-h+g(d-h) & quad "当" 0≤h≤v).) $]
  #eq(7)[$ display(f(v)≤α r+K"," quad r≤17/4 space ⇒ space f(v)≤40/9.) $]
  $A,B_0$ 分别取 $λ,d-λ$。对全体 $h in I$，
  #eq(8)[$ display(G(h)≤1/2"," quad min{h,d-h}≥17/4 space ⇒ space G(h)≤8/17.) $]
]

== 表 1　每个站点被计算几次
按 $v_1≤dots.c≤v_(2m)$ 排序，并列时让 $A$ 排第一，$B_0$ 排最后。以序号区分左右半，记 #box[$a=v_m$]，#box[$b=v_(m+1)$]。删右半任一项，用 $γ(a)$ 作中心。删左半任一项，用 $γ(b)$。中心只须给出上界，无须是最优点。

#table(columns: (1.4fr,1fr,1fr,1.4fr), align: center + horizon, inset: (x:4pt,y:6pt), stroke: (x:none,y:rule),
 fill: (x,y) => if y==0 {tint},
 table.header([#badge[保留点的序号]], [#badge[用 $a$ 的次数]], [#badge[用 $b$ 的次数]], [#badge[十八方时]]),
 [$1,…,m$], [$m$], [$m-1$], [9 次、8 次],
 [$m+1,…,2m$], [$m-1$], [$m$], [8 次、9 次],
)
左半的一个点在删右半时总被保留，删左半时恰好有一次轮到它自己被删。右半反过来。若 #box[$a=b$]，仍按所删序号分列，计数不变。

== 外侧 $2m-2$ 项
暂去掉第 $m,m+1$ 项。左边剩余的 $m-1$ 项可用 (6) 第一行，右边用第二行。两端点分别只有 $h,d-h$，故每侧只有 $m-2$ 项需要计误差 $g$。外侧总费用至多
#eq(9)[$ display((m-1)[m a+(m-1)b+m(d-b)+(m-1)(d-a)]+(m-2)E,) $]
$ E=m g(a)+(m-1)g(d-a)+(m-1)g(b)+m g(d-b). $
#note[逐项复算　以左侧为例，除去中间点后有 $m-1$ 项，其中 $A$ 恰好贡献 $m a+(m-1)b$。余下 $m-2$ 项各至多在此基础上再加 $m g(a)+(m-1)g(b)$。反向便是右侧。]

#pagebreak()
= 4　保留一次计数差 <nine>
== 补上中间两项
记第 $i$ 个点的距离函数为 $f_i$。从两个中间点的总贡献中分别扣去 $(m-1)b$ 和 $(m-1)(d-a)$，剩余
$ U&=m f_m(a)+(m-1)(f_m(b)-b), \
  V&=m f_(m+1)(b)+(m-1)(f_(m+1)(a)-(d-a)). $
把扣去的两项加到 (9) 主项上，$a,b$ 的系数都抵消，得到
#eq(10)[$ display(B≤2m(m-1)d+U+V+(m-2)E.) $]
由 $f_m(b)≤f_m(a)+b-a$ 和 (7)，又因 $α≤(m-1)/(2m-1)$，有
$ U≤(2m-1)f_m(a)-(m-1)a ≤ (2m-1) K. $
将直径反向并交换两个中间点，对 $V$ 也得到同一上界。

== $m≥10$ 时可以放宽次数
由非负性和 (8)，$E≤m(G(a)+G(b))≤m$。因此余项至多
$ 2(2m-1) K+m(m-2) ≤ m^2+m(m-2)=2m(m-1), $
其中用到 $4K=169/17<10≤m$。与 (10) 相加就得到 (3)。

== $m=9$ 时分别核对两个 72
此时 $2m(m-1)=144$。式 (9) 中 $7E$ 的四个系数按 $g(a),g(d-a),g(b),g(d-b)$ 的次序为 $63,56,56,63$。把两个 56 各写成 $63-7$，则 (10) 变为
#panel[
  #eq(11)[$ display(B≤144d+underbrace(U+63G(a)-7g(b),L)+underbrace(V+63G(b)-7g(d-a),R).) $]
]
令 $r=min{a,d-a}$，分两种情况估计左侧余项 $L$。

*若 #box[$r≥17/4$]。*　由 (8) 的第二个界，
$ L ≤ 17 K+63·8/17=169/4+504/17=4889/68<72. $

*若 #box[$r≤17/4$]。*　(7) 给 $f_9(a)≤40/9$。因 $a≤b$，(6) 给 $f_9(b)-b≤g(b)$。于是
$ L≤9·40/9+8g(b)+63/2-7g(b)=40+63/2+g(b)≤72. $
最后用 $g(b)≤G(b)≤1/2$。反向后 $(a,b)$ 换为 $(d-b,d-a)$，故 $R≤72$。这样 $B≤144(d+1)$。只需补证引理 3。
#pagebreak()
= 5　怎样给每个站点分配位置 <gate>
本页证明 (6)。只看一个站点，沿用引理 2 的 $p,q,f$。以
$ s=(p-q+d)/2, quad u=(p+q-d)/2 $
表示沿直径的位置和超出直径的半周长。则 $p=s+u$，$q=d-s+u$，由 $p,q≤d$ 和三角不等式，$0≤u≤min{s,d-s}$。

== 先在靠近的半段计算
必要时将线段反向，使 $s≤d/2$。在这个方向取
#eq(12)[$ display(v=max{λ,((s+1)d)/(d+2)}"," quad c=(1+2/d)v-1.) $]
故 $λ≤v≤d/2$，$c≥max{1,s}$。回到原方向，这等于把 $(s+1)d/(d+2)$ 截到区间 $I$。两端点分别取得 $λ$ 与 $d-λ$。这里 $v$ 只是排序用的坐标，不要求 $γ(v)$ 离 $x$ 最近。

== 给引理 2 的两个数找同一个上界参数
在 $h=v$ 处取 (5) 的 $p',q'$。要找 $1≤y≤2c-1$，使 $p'≤y+1$、$q'≤d-y+1$。

*若 $u≤1$。*　令 $y=max{1,s}$。当 $s≥1$ 时直接代入。当 $s<1$ 时 $p'≤s+u≤2$ 且 $q'≤d$，也满足要求。

*若 $u>1$。*　令 $w=u-1$，从下列交集中取 $y$，
$ [s-w,s+w] ∩ [p'-1,d+1-q']. $
第二段非空，因为 $p'+q'≤d+2$。又 $p'-1≤p-1=s+w$，$d+1-q'≥d+1-q=s-w$，两段相交。由 $u≤min{s,d-s}$ 得第一段含于 $[1,d-1]$ 且 $s+w≤2s-1≤2c-1$。

== 配方，再沿直径延拓
将上界代入 (5)。因为 $abs(y-c)≤c-1$，最末一步可用 $y=1$ 代回计算，
#eq(13)[$ display(f(v)^2 &≤ (1-v/d)(y+1)^2+v/d (d-y+1)^2-v(d-v) \
  &= (y-c)^2 + 4(1+1/d)v(1-v/d) \
  &≤ (1-c)^2 + 4(1+1/d)v(1-v/d)=ϕ(v)^2.) $]
#cat 平方距离不等式说明 $f(h)^2-h^2$ 关于 $h$ 凸。在 $v,d$ 两端用 (13) 和 $q≤d$ 比较，它不超过仿射函数 $4(1-h/d)$，故在 $[v,d]$ 上也不超过它。于是 $f(h)≤ϕ(h)$。

另有 $ϕ(d-v)^2-ϕ(v)^2=(d-2v)(d-4/d)≥0$。反向应用同一凸性和 $p≤d$，在 $[0,v]$ 得 #box[$f(h)≤ϕ(d-h)$]。恢复原方向即得 (6)。

#pagebreak()
= 6　分配位置处的费用与两侧误差 <err>
== 本点费用 (7)
仍在 $s≤d/2$ 的方向，故 $r=v$。下面参照 #url(liu)[Liu 引理 4.2 的证明]，直接推导本节需要的三点估计。
#eq(14)[$ display(u^2≤u+s(1-s/d).) $]
$u≤1$ 时显然。否则在 (4) 中对 $A,B_0,x$ 依次取非负权重 $d(u-1)+s, d u-s,d$，总和为 $2d u$。左减右为 $d[d u^2-d u-s(d-s)]≤0$，即得 (14)。

若 $v=λ$，由 (13) 有 $f(v)≤sqrt(λ^2+4)=17/4=α λ+K$。否则 $s=c$，由 $y$ 的选法，#box[$abs(y-c)≤w=max{0,u-1}$]。若 $w≤1$，由 (13) 第二行得 $f(v)^2≤1+4v≤5v-2$，这里用 #box[$(1+1/d)(1-v/d)≤1$]。若 $w>1$，由 (14) 得 $w^2≤s(1-s/d)-w≤s-1$，故
$ f(v)^2 ≤ s-1+4(1+1/d)v(1-v/d) ≤ 5v-2+(6v-4v^2)/d ≤ 5v-2. $
对平方根作切线估计，再代入 $α=8/17$，得到
$ sqrt(5v-2)≤α v+5/(4α)-(2α)/5 < α v+K. $
若 $v≤17/4$，两支合起来给出 $f(v)≤max{17/4,sqrt(77)/2}<40/9$。这就证明了 (7)。

== 两侧误差 (8)
$ϕ(h)$ 是向量 $(h-2/d,2sqrt(1-1/d^2))$ 的欧氏范数，故 $G$ 对称且凸，在 $I$ 的端点达到最大值。在 $λ$ 处对两个平方根分别用切线界，由 $d-λ≥17/4$ 得
$ g(λ)≤1/2-(8λ)/(17d), quad g(d-λ)≤(2λ)/(d(d-λ))≤(8λ)/(17d). $
相加得 $G≤1/2$。若 $h,d-h≥17/4$，有理化给 $g(h)≤(2/h)(1-h/d)≤(8/17)(1-h/d)$，加上反向式得 $G≤8/17$。引理 3 与定理 1 得证。#h(1fr)$square.stroked$

#v(7pt)
#refs[
  #badge[文献与核验]　#url(sing(1))[D. P. Singh, _Can four hard tensors stay hard together?_, v1, pp. 1–2.]

  #url(zhou(55))[H. Zhou, _Asymptotic Spectral Geometry and the Complexity of Tensors_, v3, pp. 25, 48, 55, 59.]

  #url(amv(17))[J. Alman, M. Michałek 与 V. Vassilevska Williams, _Upper and lower bounds for the universal asymptotic rank exponent_, v1, pp. 8, 10, 17–18.]　#url(liu)[Y. Liu, _A uniform exponent bound for asymptotic tensor rank_, v1, §4.]

  #url(refbase+"lean/FaceScale.lean#L92-L112")[FaceScale.lean 的 Diameter] 明列几何前提。六个模块核对 $Δ>d$ 时从这些前提到 (3) 的推理。引理 2 的几何依据、$Δ=d$ 与谱对偶步骤由正文说明，未形式化。
]
#signoff
