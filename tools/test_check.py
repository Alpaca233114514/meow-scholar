import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from check import audit, paper


class BadgeTests(unittest.TestCase):
    def test_review_scopes(self):
        with tempfile.TemporaryDirectory() as tmp, patch("check.ROOT", Path(tmp)):
            path = Path(tmp) / "papers/2026/MS-2026-0004"
            path.mkdir(parents=True)
            (path / "paper.pdf").write_bytes(b"%PDF-1.7\n%%EOF")

            def render(status, *keys):
                meta = dict(id=path.name, title="test", category="math", version=1,
                            authors=["a"], credits={}, ai="none", claims=[], status=status,
                            evidence={k: f"https://example.org/{k}" for k in keys})
                (path / "metadata.json").write_text(json.dumps(meta), encoding="utf8")
                return paper(path, False)

            machine = render("preprint", "machine_review")
            self.assertIn("[🤖 机器评审](https://example.org/machine_review)", machine)
            self.assertNotIn("人工评审", machine)
            self.assertNotIn("Lean 验证", machine)
            human = render("preprint", "review")
            self.assertIn("人工评审", human)
            self.assertNotIn("机器评审", human)
            both = render("published", "machine_review", "review", "decision")
            self.assertIn("机器评审", both)
            self.assertIn("人工评审", both)
            with self.assertRaisesRegex(ValueError, "人工评审"):
                render("published", "machine_review", "decision")


class LeanTests(unittest.TestCase):
    def test_valid(self):
        audit("theorem t : True := True.intro", ["t"])
        audit("theorem t : (True ∧ True) = True := by simp", ["t"])

    def test_invalid(self):
        for code in ("theorem t : False := by sorry", "axiom t : False",
                     "theorem t : False := by trivial", "def t := 1",
                     "theorem other : True := True.intro",
                     "theorem t : False := by exact (by exact «sorryAx» False true)"):
            with self.subTest(code=code), self.assertRaises(ValueError):
                audit(code, ["t"])


if __name__ == "__main__":
    unittest.main()
