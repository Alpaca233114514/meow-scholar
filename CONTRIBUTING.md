# 投稿、评审与修订

## 发表一篇预印本

仓库默认采用 [Apache License 2.0](LICENSE)。使用其他许可证时，请在文章所属目录的 README.md 中写明许可名称、链接、适用文件和署名要求，并在 metadata.json 中填写 `license`。正文、代码和数据可分别说明。

1. 从最新 main 建分支。查看同年目录及未合并 PR，取下一个四位流水号。冲突时由编辑协调。编号按首次归档年份固定。
2. 将 [元数据样例](templates/metadata.json) 复制到新目录，替换编号、标题、分类、作者与 AI 声明。仅提交有权公开的材料。作者可用公开笔名。无 AI 辅助请填“未使用”，否则注明工具、用途和人工核查范围。
3. 在仓库根目录用 Python 3.10+ 运行 `python tools/check.py --write`，核对 README 变化后运行 `python tools/check.py`。只用标准库。
4. 提交 PR，说明贡献、局限和希望重点审查的命题。编辑核对文件、署名、授权和范围，通过 CI 与常规代码审查后合并为预印本。预印本不要求 Lean 或实验材料。

```text
papers/2026/MS-2026-0004/
├── paper.pdf           必填
├── metadata.json       必填
├── source/             排版源文件
├── experiments/        实验代码与复现说明
├── data/               可公开数据或获取说明
└── proofs/Main.lean    可选的 Lean 4 单文件证明
```

## 评审与纠错

任何人都可通过 [Issue](https://github.com/Alpaca233114514/meow-scholar/issues/new/choose) 或 PR Review 署名评议。指出具体版本、页码、假设、推导或可复现的反例。披露利益冲突和 AI 辅助，正式意见由人署名负责。作者逐项回应并链接修订。开放讨论可在 Issue 继续，启用 Discussions 后也可在那里讨论选题。

编辑通过 PR 记录决定。初始状态为 `preprint`。正式收录改为 `published`，附评审和决定，合并后可按 `MS-2026-0004-v1` 建 Release 存档。实质争议未解决时用 `disputed`，撤稿用 `retracted`。保留原记录和理由，恢复状态也要说明依据。撤稿及争议期间撤下不再有效的认证。

修订沿用原编号。正文变化递增整数 version，在 PR 写明变更，逐项复查并移除不再适用的认证。补证明、复现和纠错可单独投稿，在 credits 按角色记录，例如 `{"形式化证明":"甲","纠错":"乙"}`，保留原创署名。原三篇的空作者列表仅用于历史资料待补。

## 认证依据

在 metadata.json 的 evidence 对象中按需填写以下键，值为对应版本的公开 HTTPS 永久链接。编辑核实记录后再加入，运行目录更新命令即可显示。CI 仅核对字段、链接格式、PDF 首尾标记及证明，不判断评审质量或链接内容。

| 键 | 公开记录应包含 |
|---|---|
| decision | 编辑决定、版本和理由，非预印本必填 |
| machine_review | 🤖 机器评审。列出版本、工具、具体命题、核对方法、证据、局限及通过结论。披露工具是否也参与撰写或补证。 |
| review | 👤 人工评审。独立评审人署名、意见、作者回应与通过结论。 |
| reproduction | 独立复现者、环境、数据、命令、预期与实测差异 |
| lean | 通过的 CI、覆盖范围、人工逐条核对原文与定理假设及结论的记录 |

两种评审可以分别记录。机器评审通过后可先为预印本添加对应徽章，不能代替正式收录所需的人工评审。单独通过 CI 不授予评审徽章。原稿或证明修订后须重新核对评审适用范围。

实验请附环境版本、随机种子、输入来源和可接受误差。CI 不自动运行投稿实验。复现和证明可以分别完成，无需依次升级。

## 补充 Lean 证明

使用 [lean-toolchain](lean-toolchain) 指定的 Lean 4 和随附标准库。当前仅支持单文件，不安装投稿者依赖。把下例保存为 `proofs/Main.lean`，再将 claims 改成示例下方的数组。示例仅演示流程，投稿时换成实际命题。

```lean
theorem addZero (n : Nat) : n + 0 = n := by rfl
```

```json
[{"reference":"第 2 页，引理 1","theorem":"addZero"}]
```

在装有对应 Lean 的隔离环境执行 `python tools/check.py --lean`。使用全限定定理名。检查器要求无警告编译，拒绝 sorry、admit、新公理及 native_decide 等标记（含注释），用 `#print` 检查声明种类，逐条用 `#print axioms` 限定依赖为 propext、Classical.choice、Quot.sound 的子集。请列出所有申请认证的结论。

Lean 源码可以执行代码。只在无凭证、可丢弃的环境核验陌生投稿。自动检查无法排除恶意元编程、遗漏命题或弱化假设。评审人要检查源码、导入和定理陈述。每个 PR 和手动触发的 Journal 工作流都会运行 Lean 回归测试。合并后若无证明稿件，main 的推送检查仅核验归档和目录。
