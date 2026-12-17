import Lean
import ArticleV5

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
    let types := ci.type.getUsedConstantsAsSet
    let body := match ci.value? (allowOpaque := true) with
      | some v => v.getUsedConstantsAsSet
      | none => ({} : NameSet)
    for q in ci.getUsedConstantsAsSet do
      if let some m := moduleName q then
        if keep.contains m then
          stack := stack.push q
          let kind := if types.contains q then
            (if body.contains q then "B" else "T") else
            (if body.contains q then "V" else "S")
          row := row.push (kind ++ q.toString)
    file.putStrLn (String.intercalate "\t" row.toList)
  file.flush
  IO.println s!"Checked local closure of {done.size} declarations"


#inspectEden "owned.txt" "proof.tsv" EdenFive.common EdenFive.bounds EdenFive.requested_limit EdenFive.sharper_limit EdenFive.lower EdenFive.lower11505 EdenFive.upper EdenFive.upper12926 EdenFive.million EdenFive.separate_tails EdenFive.separate_windows EdenFive.effective EdenFive.converges EdenForty.Packed.verified01 EdenForty.Packed.allExact01 EdenForty.Packed.allPriced01 Eden897.upper IndependentAxis.limits IndependentAxis.identify IndependentAxis.raw_mean IndependentAxis.pair EdenRect.correct EdenRect.effective EdenRect.converges
#print axioms EdenFive.common
#print axioms EdenFive.bounds
#print axioms EdenFive.requested_limit
#print axioms EdenFive.sharper_limit
#print axioms EdenFive.lower
#print axioms EdenFive.lower11505
#print axioms EdenFive.upper
#print axioms EdenFive.upper12926
#print axioms EdenFive.million
#print axioms EdenFive.separate_tails
#print axioms EdenFive.separate_windows
#print axioms EdenFive.effective
#print axioms EdenFive.converges
#print axioms EdenForty.Packed.verified01
#print axioms EdenForty.Packed.allExact01
#print axioms EdenForty.Packed.allPriced01
#print axioms Eden897.upper
#print axioms IndependentAxis.limits
#print axioms IndependentAxis.identify
#print axioms IndependentAxis.raw_mean
#print axioms IndependentAxis.pair
#print axioms EdenRect.correct
#print axioms EdenRect.effective
#print axioms EdenRect.converges
