import Lean
import PaperBounds

/-! Independent, read-only dependency walk. This audit is outside the proof. -/
open Lean Elab Command
set_option maxHeartbeats 0

elab "#edenPaths" seeds:ident+ : command => do
  let env ← getEnv
  let modules := env.header.moduleNames
  let mut allow : NameSet := {}
  for s in (← IO.FS.readFile "modules.txt").splitOn "\n" do
    if !s.isEmpty then allow := allow.insert s.toName
  let mut seen : NameSet := {}
  let mut todo : Array Name := seeds.map (fun x => x.getId)
  let out ← IO.FS.Handle.mk "paths.tsv" .write
  while !todo.isEmpty do
    let x := todo.back!
    todo := todo.pop
    if seen.contains x then continue
    seen := seen.insert x
    let some idx := env.getModuleIdxFor? x | throwError "absent declaration {x}"
    let m := modules[idx.toNat]!
    unless allow.contains m do throwError "outside the manifest {m} {x}"
    let some ci := env.find? x | throwError "missing body {x}"
    let kind ← match ci with
    | .axiomInfo _ => throwError "local axiom {x}"
    | .thmInfo _ => pure "thm"
    | .defnInfo d =>
      if d.safety != .safe then throwError "non-safe definition {x}"
      pure (if d.value.isRawNatLit then "nat" else "def")
    | .opaqueInfo _ => pure "opaque"
    | .ctorInfo _ => pure "constructor"
    | .inductInfo _ => pure "inductive"
    | .recInfo _ => pure "recursor"
    | .quotInfo _ => throwError "local quotient primitive {x}"
    let mut successors : Array String := #[]
    for y in ci.getUsedConstantsAsSet do
      if let some iy := env.getModuleIdxFor? y then
        if allow.contains modules[iy.toNat]! then
          todo := todo.push y
          successors := successors.push y.toString
    out.putStrLn (String.intercalate "\t" ([m.toString,kind,x.toString] ++ successors.toList))
  out.flush
  IO.println s!"Local declarations found {seen.size}"

#edenPaths EdenPaper.eden_fpp_time_constant_z2 EdenPaper.unique_limit EdenPaper.strict EdenPaper.interval EdenPaper.lower_fine
