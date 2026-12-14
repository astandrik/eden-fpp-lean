import Lean
import TheoremThree

/-! Read-only proof dependency traversal. No declaration is generated here.
The list of relevant modules is obtained from the independently checked imports. -/
open Lean Elab Command
set_option maxHeartbeats 0

elab "#inspectEden " src:str out:str seeds:ident+ : command => do
  let env ← getEnv
  let moduleName (x : Name) : Option Name :=
    (env.getModuleIdxFor? x).map fun idx => env.header.moduleNames[idx.toNat]!
  let mut keep : NameSet := {}
  for row in (← IO.FS.readFile src.getString).splitOn "\n" do
    unless row.isEmpty do keep := keep.insert row.toName
  let mut done : NameSet := {}
  let mut stack := seeds.map (fun s => s.getId)
  let file ← IO.FS.Handle.mk out.getString .write
  while let some x := stack.back? do
    stack := stack.pop
    if done.contains x then continue
    done := done.insert x
    let some owner := moduleName x | throwError "missing module for {x}"
    unless keep.contains owner do throwError "unbound module {owner}"
    let some ci := env.find? x | throwError "declaration not found {x}"
    let kind ← match ci with
    | .axiomInfo _ | .quotInfo _ => throwError "unexpected primitive {x}"
    | .thmInfo _ => pure "thm"
    | .defnInfo d =>
      unless d.safety == .safe do throwError "unexpected safety of {x}"
      pure (if d.value.isRawNatLit then "nat" else "def")
    | .opaqueInfo _ => pure "opaque"
    | .inductInfo _ => pure "inductive"
    | .ctorInfo _ => pure "ctor"
    | .recInfo _ => pure "rec"
    let mut row := #[owner.toString,kind,x.toString]
    for q in ci.getUsedConstantsAsSet do
      if let some m := moduleName q then
        if keep.contains m then
          stack := stack.push q
          row := row.push q.toString
    file.putStrLn (String.intercalate "\t" row.toList)
  file.flush
  IO.println s!"Checked local closure of {done.size} declarations"

#inspectEden "names.txt" "joined.tsv" EdenRevision.strong
#print axioms EdenRevision.strong
