import Lean.Replay
import Lean.Util.Sorry

/- Adapted from Orchard contributors, MIT (LICENSE-Orchard).
   https://github.com/renellis-dev/orchard/blob/340613f4dd85f9b005ead14629b27b708cb66418/cases/atg/lean/ReplayProject.lean
   仅重放新增的 Sparse 模块。Replay just the new Sparse module. -/
open Lean

def project : Array Name := #[`Sparse]
def conclusions : Array Name := #[`SparseExtraction.powerBound, `SparseExtraction.regularRows,
  `SparseExtraction.scoreBound, `SparseExtraction.separablePower, `SparseExtraction.rankOneExact]
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let mut deps : Array Import := #[]
  let mut decls : Std.HashMap Name ConstantInfo := {}
  let mut proofs : Nat := 0
  let mut generated : Nat := 0
  for m in project do
    let (md, _) ← readModuleData (← findOLean m)
    for i in md.imports do
      if !project.contains i.module && !deps.any (fun a => a.module == i.module) then
        deps := deps.push i
    for ci in md.constants do
      if ci.isUnsafe || ci.isPartial then
        generated := generated + 1
        continue
      if ci.getUsedConstantsAsSet.contains `sorryAx then
        throw <| IO.userError s!"Placeholder found in {ci.name}"
      if let .axiomInfo _ := ci then
        throw <| IO.userError s!"Local axiom {ci.name}"
      if let .thmInfo _ := ci then proofs := proofs + 1
      if let some old := decls[ci.name]? then
        unless old.type == ci.type do
          throw <| IO.userError s!"Duplicate declaration mismatch for {ci.name}"
      decls := decls.insert ci.name ci
  let env ← importModules deps {}
  for m in project do
    if env.header.moduleNames.contains m then
      throw <| IO.userError s!"Project module already in base: {m}"
  for q in conclusions do
    unless decls.contains q && !env.contains q do
      throw <| IO.userError s!"Missing or preloaded theorem {q}"
  IO.println s!"Modules {project.size}, safe declarations {decls.size}, theorem entries {proofs}, unsafe/partial codegen entries skipped {generated}."
  let checked ← Lean.Environment.replay decls env
  for (n, _) in decls do
    unless checked.contains n do throw <| IO.userError s!"Missing after replay: {n}"
  for q in conclusions do IO.println s!"Rechecked {q}"
  IO.println "PASS. Kernel replay with only upstream dependencies preloaded."
