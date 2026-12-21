import argparse
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
LABELS = {"preprint": "预印本", "published": "正式收录", "disputed": "有争议", "retracted": "已撤稿"}
BADGES = {"machine_review": "🤖 机器评审", "review": "👤 人工评审",
          "reproduction": "独立复现", "lean": "Lean 验证"}
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
LEGACY = {"MS-2026-0001", "MS-2026-0002", "MS-2026-0003"}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def nonempty(s):
    return isinstance(s, str) and bool(s.strip())


def audit(source, names):
    require(not re.search(r"\b(sorry|admit|axiom|axioms|constant|constants|sorryAx|native_decide)\b", source),
            "证明含占位符、新公理或 native_decide（也请检查注释）")
    # 按行匹配追加指令，避免把其他消息当作结果。Match each appended command by line.
    lines = {}
    for name in names:
        source += f"\n#print {name}\n#print axioms {name}\n"
        lines[source.count("\n") - 1] = (name, True)
        lines[source.count("\n")] = (name, False)
    proc = subprocess.run(["lean", "--stdin", "--json"], input=source, encoding="utf-8",
                          capture_output=True, timeout=120, cwd=ROOT)
    for row in proc.stdout.splitlines():
        msg = json.loads(row)
        data = msg["data"]
        require(msg["severity"] == "information", data)
        entry = lines.pop(msg["pos"]["line"], None)
        if entry is None:
            continue
        name, declaration = entry
        if declaration:
            require(data.startswith(f"theorem {name} ") or data.startswith(f"theorem {name}.{{"), "需要定理声明")
            continue
        print(data)
        if data == f"'{name}' does not depend on any axioms":
            continue
        match = re.fullmatch(re.escape(f"'{name}' depends on axioms: ") + r"\[([^\]]+)\]", data)
        require(match and set(re.split(r",\s*", match[1])) <= ALLOWED, data)
    require(proc.returncode == 0 and not lines, f"Lean 检查不完整 {lines} {proc.stderr}")


def paper(path, run):
    meta = json.loads((path / "metadata.json").read_text(encoding="utf8"))
    key = path.name
    require(re.fullmatch(r"MS-[0-9]{4}-[0-9]{4}", key) and key == meta["id"]
            and path.parent.name == key[3:7], "编号与年份不匹配")
    with (path / "paper.pdf").open("rb") as pdf:
        require(pdf.read(5) == b"%PDF-" and pdf.seek(0, 2) > 8, "PDF 文件头或长度异常")
        pdf.seek(max(0, pdf.tell() - 1024))
        require(b"%%EOF" in pdf.read(), "缺少 PDF 结束标记")
    for field in ("title", "category", "ai"):
        require(nonempty(meta[field]) and not re.search(r"[|\r\n]", meta[field]), field)
    require(type(meta["version"]) is int and meta["version"] > 0, "版本号错误")
    authors = meta["authors"]
    require(isinstance(authors, list) and all(map(nonempty, authors)) and (authors or key in LEGACY), "缺少署名")
    require(isinstance(meta["credits"], dict) and all(nonempty(k) and nonempty(v)
            for k, v in meta["credits"].items()), "贡献请按角色填写署名字符串")
    status, evidence = meta["status"], meta["evidence"]
    require(status in LABELS and isinstance(evidence, dict)
            and evidence.keys() <= set(BADGES) | {"decision"}, "状态或认证类型错误")
    for link in evidence.values():
        require(re.fullmatch(r"https://[^\s()]+", link), "请提供公开证据链接")
    require(status == "preprint" or "decision" in evidence, "缺少编辑决定")
    require(status != "published" or "review" in evidence, "正式收录缺少人工评审记录")
    claims = meta["claims"]
    require(isinstance(claims, list) and (claims or "lean" not in evidence), "缺少 Lean 命题")
    names = []
    for item in claims:
        name = item["theorem"]
        require(nonempty(item["reference"]) and re.fullmatch(r"[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*", name)
                and name not in names, "请核对定理名称及原文位置")
        names.append(name)
    proofs = list(path.rglob("*.lean"))
    require(proofs == ([path / "proofs" / "Main.lean"] if names else []), "证明文件与命题清单不匹配")
    if names and run:
        audit(proofs[0].read_text(encoding="utf8"), names)
    rel = path.relative_to(ROOT).as_posix()
    badges = " · ".join(f"[{label}]({evidence[k]})" for k, label in BADGES.items() if k in evidence)
    return (f"| [{key}]({rel}/metadata.json) | [{meta['title']}]({rel}/paper.pdf) | "
            f"{meta['category']} | v{meta['version']} · {LABELS[status]} | {badges or '—'} |")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", action="store_true", help="更新 README 目录")
    parser.add_argument("--lean", action="store_true", help="在可信或隔离环境中执行 Lean")
    args = parser.parse_args()
    root = ROOT / "papers"
    require(not any(p.is_symlink() for p in root.rglob("*")), "论文目录不接受符号链接")
    rows = []
    for year in sorted(root.iterdir()):
        require(year.is_dir() and not year.is_symlink(), str(year))
        for path in sorted(year.iterdir()):
            print(path.name)
            require(path.is_dir() and not path.is_symlink(), str(path))
            rows.append(paper(path, args.lean))
    require(rows and not list(ROOT.glob("*.pdf")), "请按年份和论文编号归档")
    readme = ROOT / "README.md"
    old = readme.read_text(encoding="utf8")
    before, rest = old.split("<!-- catalog -->\n")
    _, after = rest.split("<!-- /catalog -->")
    header = "| 编号与元数据 | 论文 PDF | 分类 | 版本与状态 | 认证记录 |\n|---|---|---|---|---|\n"
    new = before + "<!-- catalog -->\n" + header + "\n".join(rows) + "\n<!-- /catalog -->" + after
    if args.write:
        readme.write_text(new, encoding="utf8")
    else:
        require(old == new, "请运行 python tools/check.py --write 更新目录")


if __name__ == "__main__":
    main()
