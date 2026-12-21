import unittest
from check import audit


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
