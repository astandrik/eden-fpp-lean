import Lean
import ArticleRim7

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


#inspectEden "owned.txt" "proof.tsv" EdenQuad.Controls.raw_digit EdenQuad.Controls.first_lag EdenQuad.Controls.last_lag EdenQuad.Controls.lag_rate EdenQuad.Controls.payments EdenQuad.Controls.orientation EdenQuad.Controls.dense_only EdenQuad.Controls.wrong_size EdenSeven.Reprice.Controls.real_repair EdenSeven.Reprice.Controls.stale_height EdenSeven.Reprice.Controls.low_column EdenSeven.Reprice.Controls.low_budget EdenSeven.Reprice.Controls.unpaid EdenSeven.Reprice.Controls.moved EdenSeven.Reprice.Controls.escaped EdenSeven.Reprice.Controls.adjacent EdenSeven.Reprice.Controls.lost Marked1329.WestGate.Controls.reachable Marked1329.WestGate.Controls.jump_exact Marked1329.WestGate.Controls.scalar_decode Marked1329.WestGate.Controls.same_signal Marked1329.WestGate.Controls.physical_control Marked1329.WestGate.Controls.recorded_decode Marked1329.WestGate.Controls.recorded_obstruction Marked1329.WestGate.Controls.recorded_rejected Marked1329.RimExample.reached Marked1329.RimExample.value_eq Marked1329.RimExample.correct_sign Marked1329.RimExample.wrong_sign Marked1329.RimExample.decimal_bracket IndependentAxis.raw_mean IndependentAxis.pair IndependentAxis.identify EdenDistance.uniform_theorem EdenArticle7.from_rates EdenArticle7.packet EdenArticle7.observations EdenArticle7.bounds_for_million EdenArticle7.lower_of_tables EdenArticle7.upper_of_signs EdenQuad.Tilt.budget_of EdenQuad.Propagate.paid EdenQuad.Tri.pass EdenQuad.Raw.exact_all Marked1329.WestGate.axis Fast1329.packet_eq EdenArticle7.bounds EdenArticle7.strict EdenArticle7.input_bounds EdenArticle7.million EdenArticle7.marginals EdenArticle7.earlier_windows EdenArticle7.effective EdenArticle7.converges EdenArticle7.joint_rim Raw1329.A0_0.Control.without_charge Raw1329.A0_0.Control.charged Raw1329.A0_0.Control.negative_ray Raw1329.A0_0.Control.original_ray Signed1329.Route.all_classes Signed1329.Route.signs_of_checks Fast1329.gridChecks EdenQuad.Tri.sizes EdenQuad.Tri.checked EdenArticle7.input_21554 EdenArticle7.lower EdenUpper1329.all_signs EdenArticle7.upper EdenArticle7.input_1329 EdenArticle7.previous_price EdenArticle7.passes_threshold Rim7.scalar_mass Rim7.cut_allowed Rim7.origin_digit Rim7.exposed Arithmetic1329.speed
#print axioms EdenQuad.Controls.raw_digit
#print axioms EdenQuad.Controls.first_lag
#print axioms EdenQuad.Controls.last_lag
#print axioms EdenQuad.Controls.lag_rate
#print axioms EdenQuad.Controls.payments
#print axioms EdenQuad.Controls.orientation
#print axioms EdenQuad.Controls.dense_only
#print axioms EdenQuad.Controls.wrong_size
#print axioms EdenSeven.Reprice.Controls.real_repair
#print axioms EdenSeven.Reprice.Controls.stale_height
#print axioms EdenSeven.Reprice.Controls.low_column
#print axioms EdenSeven.Reprice.Controls.low_budget
#print axioms EdenSeven.Reprice.Controls.unpaid
#print axioms EdenSeven.Reprice.Controls.moved
#print axioms EdenSeven.Reprice.Controls.escaped
#print axioms EdenSeven.Reprice.Controls.adjacent
#print axioms EdenSeven.Reprice.Controls.lost
#print axioms Marked1329.WestGate.Controls.reachable
#print axioms Marked1329.WestGate.Controls.jump_exact
#print axioms Marked1329.WestGate.Controls.scalar_decode
#print axioms Marked1329.WestGate.Controls.same_signal
#print axioms Marked1329.WestGate.Controls.physical_control
#print axioms Marked1329.WestGate.Controls.recorded_decode
#print axioms Marked1329.WestGate.Controls.recorded_obstruction
#print axioms Marked1329.WestGate.Controls.recorded_rejected
#print axioms Marked1329.RimExample.reached
#print axioms Marked1329.RimExample.value_eq
#print axioms Marked1329.RimExample.correct_sign
#print axioms Marked1329.RimExample.wrong_sign
#print axioms Marked1329.RimExample.decimal_bracket
#print axioms IndependentAxis.raw_mean
#print axioms IndependentAxis.pair
#print axioms IndependentAxis.identify
#print axioms EdenDistance.uniform_theorem
#print axioms EdenArticle7.from_rates
#print axioms EdenArticle7.packet
#print axioms EdenArticle7.observations
#print axioms EdenArticle7.bounds_for_million
#print axioms EdenArticle7.lower_of_tables
#print axioms EdenArticle7.upper_of_signs
#print axioms EdenQuad.Tilt.budget_of
#print axioms EdenQuad.Propagate.paid
#print axioms EdenQuad.Tri.pass
#print axioms EdenQuad.Raw.exact_all
#print axioms Marked1329.WestGate.axis
#print axioms Fast1329.packet_eq
#print axioms EdenArticle7.bounds
#print axioms EdenArticle7.strict
#print axioms EdenArticle7.input_bounds
#print axioms EdenArticle7.million
#print axioms EdenArticle7.marginals
#print axioms EdenArticle7.earlier_windows
#print axioms EdenArticle7.effective
#print axioms EdenArticle7.converges
#print axioms EdenArticle7.joint_rim
#print axioms Raw1329.A0_0.Control.without_charge
#print axioms Raw1329.A0_0.Control.charged
#print axioms Raw1329.A0_0.Control.negative_ray
#print axioms Raw1329.A0_0.Control.original_ray
#print axioms Signed1329.Route.all_classes
#print axioms Signed1329.Route.signs_of_checks
#print axioms Fast1329.gridChecks
#print axioms EdenQuad.Tri.sizes
#print axioms EdenQuad.Tri.checked
#print axioms EdenArticle7.input_21554
#print axioms EdenArticle7.lower
#print axioms EdenUpper1329.all_signs
#print axioms EdenArticle7.upper
#print axioms EdenArticle7.input_1329
#print axioms EdenArticle7.previous_price
#print axioms EdenArticle7.passes_threshold
#print axioms Rim7.scalar_mass
#print axioms Rim7.cut_allowed
#print axioms Rim7.origin_digit
#print axioms Rim7.exposed
#print axioms Arithmetic1329.speed
