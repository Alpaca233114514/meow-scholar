"""核对论文中的有限算术和局部路径。只用 Python 3.10+ 标准库。"""

from itertools import combinations, product


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def moore(h):
    half = h // 2
    return 1 + 3 * (2**half - 1) if h % 2 else 2 * (2**half - 1)


def rank_checks():
    upper = (0, 4, 10, 18, 27)
    first = []
    for k in range(1, 5):
        for i in range(k + 1):
            require(upper[i] + upper[k - i] <= upper[k], "分量合并")
        r = upper[k] + 1
        h = r - upper[k - 1]
        require(moore(h) > 2 * r - 2, "核阶数")
        first.append((r, h, moore(h)))
    print("rank (r, h, M):", first)


def remainder(poly, divisor):
    # 系数由低次到高次。除式首一，运算在三元域内。
    a = [c % 3 for c in poly]
    while len(a) >= len(divisor):
        j = len(a) - len(divisor)
        lead = a[-1]
        for i, c in enumerate(divisor):
            a[i + j] = (a[i + j] - lead * c) % 3
        a.pop()
    return tuple(a)


def ball_checks():
    deficit = 3 * sum(2**i * (2**(4 - i) - 1) for i in range(4))
    low = [n for n in range(9, 46, 2) if n * (46 - n) <= deficit]
    require(deficit == 147 and low == [43, 45], "小阶区间")
    poly = (4, -4, -6, 1, 1)
    for deg in (1, 2):
        for a in product(range(3), repeat=deg):
            require(any(remainder(poly, a + (1,))), "模三因子")
    print("small orders:", low, "| monic divisors tested: 12, zero remainders: 0")
    possible = []
    for s in (1, 3, 5, 7, 9):
        for weak, edges in product(range(4), range(s * (s - 1) // 2 + 1)):
            if 3 * s + 2 * weak >= 29 + 2 * edges:
                possible.append((s, weak, edges))
    require({s for s, _, _ in possible} == {9}, "球外点数")
    least = min(s - (3 - weak) - 2 * edges for s, weak, edges in possible)
    require(least == 5, "满点下界")
    print("capacity: s = 9, at least", least, "full vertices")


def path(a, b):
    # 深度四树的顶点用从根出发的分支序列表示。根为 ()。
    k = 0
    while k < min(len(a), len(b)) and a[k] == b[k]:
        k += 1
    return [a[:i] for i in range(len(a), k, -1)] + [
        b[:i] for i in range(k, len(b) + 1)
    ]


def verify_cycle(vertices, links):
    # 按循环次序给出顶点。除了父子边外，只允许 links 中明确给出的连接。
    require(len(vertices) == len(set(vertices)) == 16, "圈的阶或重复顶点")
    allowed = {frozenset(pair) for pair in links}
    for a, b in zip(vertices, vertices[1:] + vertices[:1]):
        if frozenset((a, b)) in allowed:
            continue
        require(isinstance(a, tuple) and isinstance(b, tuple)
                and (a[:-1] == b or b[:-1] == a), "缺少实际边")


def local_checks():
    # 三个主枝依次为 0,1,2。各枝叶子依后三位选半枝、兄弟对、叶。
    leaves = [[(i,) + tail for tail in product(range(2), repeat=3)] for i in range(3)]
    a, b, c = leaves
    counts = [0, 0, 0]
    for x, y in combinations(a, 2):
        if x[1] != y[1]:
            for u, v in product(b, c):
                verify_cycle(path(x, y) + path(u, v), [(y, u), (v, x)])
                counts[0] += 1
            for u, v in combinations(b, 2):
                if u[1] != v[1]:
                    verify_cycle(path(x, y) + ["P"] + path(u, v) + ["Q"],
                                 [(y, "P"), ("P", u), (v, "Q"), ("Q", x)])
                    counts[1] += 1
        elif x[2] != y[2]:
            for u, v in product(b, c):
                verify_cycle(path(x, y) + ["P"] + path(u, v) + ["Q"],
                             [(y, "P"), ("P", u), (v, "Q"), ("Q", x)])
                counts[2] += 1
    triples = list(product(range(2), repeat=3))
    largest = 0
    for size in range(1, 9):
        for rows in combinations(triples, size):
            if all(sum(a != b for a, b in zip(x, y)) <= 1
                   for x, y in combinations(rows, 2)):
                require(sum(len(set(col)) == 1 for col in zip(*rows)) >= 2, "固定位")
                largest = max(size, largest)
    require(largest == 2 and counts == [1024, 256, 512], "局部路径核对")
    print("16-cycles (fixed roles):", counts, "| maximum code size:", largest)


if __name__ == "__main__":
    rank_checks()
    ball_checks()
    local_checks()
    print("OK")
