import Lean
import Lean.Replay
open Lean

/-! Inspect every declaration in the numeral-only files. The audit never imports
their environment extensions. Each batch starts from the ordinary Init import
and sends only safe Nat literal definitions through Lean's kernel replay. -/
def verifyOne (base : Environment) (path : String) (m : String) (n : Nat) : IO Nat := do
  let parts ← readModuleDataParts #[System.FilePath.mk path]
  unless parts.size == 1 do throw <| IO.userError "unexpected module parts"
  let some (md, _) := parts[0]? | throw <| IO.userError "empty module"
  unless md.imports.map (·.module) == #[`Init] && !md.isModule do
    throw <| IO.userError s!"unexpected imports {m} {md.imports.map (·.module)}"
  unless md.constants.size == n && md.extraConstNames.isEmpty &&
      md.constNames == md.constants.map (·.name) do
    throw <| IO.userError s!"unexpected declarations {m}"
  let mut expected : NameSet := {}
  if m.startsWith "Num" then
    let field := (m.drop 3).toString
    let label := if field.startsWith "R" then field else field.decapitalize
    expected := expected.insert ((`LatticeNums).append (Name.mkSimple label))
  else
    for i in [:n] do
      expected := expected.insert ((Name.mkSimple m).append (Name.mkSimple s!"v{i}"))
  let mut fresh : Std.HashMap Name ConstantInfo := {}
  for c in md.constants do
    let .defnInfo d := c | throw <| IO.userError "unexpected declaration kind"
    unless expected.contains c.name && d.levelParams.isEmpty && d.safety == .safe &&
        d.type == mkConst ``Nat && d.value.isRawNatLit && !c.isUnsafe && !c.isPartial do
      throw <| IO.userError s!"rejected {m} {c.name}"
    expected := expected.erase c.name
    fresh := fresh.insert c.name c
  unless expected.isEmpty && fresh.size == n do throw <| IO.userError s!"missing declaration {m}"
  let checked ← base.replay fresh
  for c in md.constants do
    let some (.defnInfo v) := checked.toKernelEnv.find? c.name | throw <| IO.userError s!"failed replay {m}"
    unless v.type == mkConst ``Nat && v.value.isRawNatLit && (some v.value == c.value?) do throw <| IO.userError s!"failed readback {m}"
  IO.println s!"accepted {m} {n}"
  pure n

def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let base ← importModules #[{module := `Init}] {} (trustLevel := 0)
  let mut count := 0
  for spec in args do
    let [path,m,n] := spec.splitOn "|" | throw <| IO.userError "expected path|module|count"
    count := count + (← verifyOne base path m n.toNat!)
  IO.println s!"replayed {args.length} modules {count} definitions"
