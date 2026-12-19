import Lean
import ArticleV6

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


#inspectEden "owned.txt" "proof.tsv" EdenSix.lower EdenSix.upper EdenSix.bounds EdenSix.strict EdenSix.original_request EdenSix.axial EdenSix.million EdenSix.previous_windows EdenSix.marginals EdenSix.previous_marginals EdenSix.tails EdenSix.effective EdenSix.converges EdenSix.common EdenSix.lower_requested EdenSix.lower_strict EdenTri.LazyHeat.fixed_start EdenTri.GridFee.all_checked EdenUpper1184.upper EdenUpper1184.all_signs Marked1184.upper_of_base IndependentAxis.limits IndependentAxis.identify IndependentAxis.raw_mean IndependentAxis.pair IndependentAxis.measurable_window EdenRect.correct EdenRect.effective EdenRect.converges EdenBands.price EdenBands.short_time EdenBands.Local.unit_price EdenSix.Spot.negative_interval EdenSix.Spot.donors EdenSix.Spot.required EdenSix.Spot.paid_literals Serial1184.Negative.wrong_table Marked1184.MaskExample.allMasks Marked1184.RimReal.reached Marked1184.RimReal.signs Marked1184.RimExample.signs Raw1184.Controls.bad_ray
#print axioms EdenSix.lower
#print axioms EdenSix.upper
#print axioms EdenSix.bounds
#print axioms EdenSix.strict
#print axioms EdenSix.original_request
#print axioms EdenSix.axial
#print axioms EdenSix.million
#print axioms EdenSix.previous_windows
#print axioms EdenSix.marginals
#print axioms EdenSix.previous_marginals
#print axioms EdenSix.tails
#print axioms EdenSix.effective
#print axioms EdenSix.converges
#print axioms EdenSix.common
#print axioms EdenSix.lower_requested
#print axioms EdenSix.lower_strict
#print axioms EdenTri.LazyHeat.fixed_start
#print axioms EdenTri.GridFee.all_checked
#print axioms EdenUpper1184.upper
#print axioms EdenUpper1184.all_signs
#print axioms Marked1184.upper_of_base
#print axioms IndependentAxis.limits
#print axioms IndependentAxis.identify
#print axioms IndependentAxis.raw_mean
#print axioms IndependentAxis.pair
#print axioms IndependentAxis.measurable_window
#print axioms EdenRect.correct
#print axioms EdenRect.effective
#print axioms EdenRect.converges
#print axioms EdenBands.price
#print axioms EdenBands.short_time
#print axioms EdenBands.Local.unit_price
#print axioms EdenSix.Spot.negative_interval
#print axioms EdenSix.Spot.donors
#print axioms EdenSix.Spot.required
#print axioms EdenSix.Spot.paid_literals
#print axioms Serial1184.Negative.wrong_table
#print axioms Marked1184.MaskExample.allMasks
#print axioms Marked1184.RimReal.reached
#print axioms Marked1184.RimReal.signs
#print axioms Marked1184.RimExample.signs
#print axioms Raw1184.Controls.bad_ray
