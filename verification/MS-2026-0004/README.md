# MS-2026-0004 · 稀疏矩阵补证

[论文与上游核验范围](../../papers/2026/MS-2026-0004/README.md) · [Lean 源码](Sparse.lean) · [重放程序](ReplaySparse.lean)

本补证由 Codex 编写，针对[英文证明第 2、3 节](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/proof.md)。直接导入上游 `Rate`，使用 `Readable.Admits` 和 `Readable.copies`。设 s 是有理矩阵 C 的非零项数，u 是行数，J 是直和份数，n 是张量幂次，M、N 是两组输出维数。

| 目标 | 结论与证明要点 |
|---|---|
| `powerBound` | 对任何可行映射，MN ≤ J·sⁿ。把单位矩阵分解为经过非零位置的两个矩阵的乘积，按中间维数限制秩。 |
| `scoreBound` | 正整数 n、J、M、N 满足 J ≤ 2^(ηn) 时，每个可行值 log₂(MN)/n ≤ log₂ s + η。 |
| `regularRows` | 在 h 次张量幂中可选 q ≤ uʰ 行，每行恰有 d 个非零项，且 sʰ ≤ (h+1)ᵘ·qd。按各行字母出现次数分组，取非零项总数最多的一组。 |
| `separablePower` | 对 C(x,y) = f(x)g(y)，在 J = 1 时通过局部缩放实现 MN = sⁿ。 |
| `rankOneExact` | 若 C 非零且所有二阶子式为零，取非零主元分解 C。对每个 n，J = 1 下 sⁿ 既可达又是上界。 |

**范围限制**　等度行筛选本身不提供输出映射。一般高秩稀疏矩阵还需形式化插值构造、批处理与标签复用、去除辅助标签及相应的极限论证。没有验证完整的定理 1 或谱比较论证。

## 复核

在隔离环境使用[固定版本的 Orchard 工程](https://github.com/renellis-dev/orchard/tree/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/lean)和 Lean 4.19.0、mathlib v4.19.0。先构建上游依赖，再将本目录的两个 Lean 文件复制到临时工程的 `cases/atg/lean` 目录。在该目录运行以下命令。[专项工作流](../../.github/workflows/sparse.yml) 在补证或工作流变更的 PR 上编译 4 个上游依赖模块和 Sparse，检查 5 项公理输出并重放新增模块。原稿 17 个模块的完整重放另见文章记录。

```sh
lake env lean -DwarningAsError=true -o Sparse.olean Sparse.lean
lake env lean --run ReplaySparse.lean
```

本地实测在 Windows 沙箱用对应版本的 lean 和已构建的依赖路径执行上述编译和重放。五项 `#print axioms` 均只列出 `propext`、`Classical.choice`、`Quot.sound`。重放时预载依赖，排除 Sparse 本身，重新检查 18 个安全声明（含 13 个定理条目），跳过 15 个不安全或部分定义的代码生成条目。五个目标全部通过。结果待人工核对。

[重放程序](ReplaySparse.lean) 改自 Orchard contributors 的 [ReplayProject.lean](https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/lean/ReplayProject.lean)，改动为限定重放模块与目标清单，保留 [MIT 许可](LICENSE-Orchard)。
