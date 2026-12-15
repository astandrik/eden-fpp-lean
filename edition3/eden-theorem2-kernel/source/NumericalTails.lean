import LineRates
import TiltBudget
import TiltedTail
import CappedSide
import EdenCalcProof

/-! Literal thresholds. Both side and line estimates use the same positive tilt. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

open EdenCalc

def TiltVerified : Prop :=
  ∃ (sites : EdenMoment.State → Finset EdenUpper.Label) (U' : EdenMoment.State → ℝ),
    (∀ i, EdenMoment.Row (14/1000) (31441037/31250000) sites U' i) ∧
    (∀ i, 1 + (14/1000)*(430000000/1000000000) ≤ U' i ∧
      U' i ≤ 1 + (14/1000)*(1390000000/1000000000)) ∧
    (∀ i, ∃ c ∈ sites i, c.1 = 0) ∧ (∀ c ∈ sites EdenMoment.seed, c.2 = 0)

theorem side_cost (paid : TiltVerified) :
    (∫ w, exp (η*min cutoff (line m w)) ∂law) ≤ exp Q := by
  obtain ⟨sites,V,rows,range,lead,flat⟩ := paid
  have cmp := line_moment (η := 14/1000) (ρ := 31441037/31250000)
    (low := 1+(14/1000)*(430000000/1000000000)) (N := cutoff)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [cutoff])
    (fun i ↦ (range i).1) rows lead EdenMoment.seed flat 499993
  exact cmp.trans (EdenMoment.side_budget (range EdenMoment.seed).2 _ (by decide))

theorem late_line (paid : TiltVerified) (x : ℝ) (hx : 0 ≤ x) :
    law.real {w | x ≤ line 1000000 w} ≤ exp (6094658059602953/10^12 - η*x) := by
  obtain ⟨sites,V,rows,range,lead,flat⟩ := paid
  have cmp := line_moment (η := 14/1000) (ρ := 31441037/31250000)
    (low := 1+(14/1000)*(430000000/1000000000)) (N := x)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) hx
    (fun i ↦ (range i).1) rows lead EdenMoment.seed flat 999996
  apply min_prob
  exact ⟨measurable_const.mul (measurable_const.min (line_measurable _)),
    cap_exp (line_measurable _) (by norm_num [η]) _,
    cmp.trans (EdenMoment.line_budget (range EdenMoment.seed).2 _ (by decide))⟩


theorem late_fixed (paid : TiltVerified) (x : ℝ) :
    law.real {w | x ≤ point 1000000 w} ≤
      exp (β*(t*D+7691/1000) + (1-β)*(2*Q') - h*x)+2*exp (Q'-η*cutoff) := by
  have side := clipped_side m H (η := η) (Q := Q) (Q' := Q') (u := cutoff)
    (by norm_num [η]) (side_cost paid) EdenCalc.tilt
  exact late_point m H (η := η) (s := s) (t := t) (β := β) (J := t*D+7691/1000)
    x (by norm_num [s]) (by norm_num [s]) rfl (by norm_num [β,t,s,η])
    (by norm_num [β,t,s,η]) (by norm_num [β,t,s,η]) EdenCalc.kernel side

theorem late712 (paid : TiltVerified) :
    law.real {w | 435712 ≤ line 1000000 w} ≤ 4942221280/10^12 :=
  (late_line paid _ (by norm_num)).trans EdenCalc.line712

theorem late810 (paid : TiltVerified) :
    law.real {w | 435810 ≤ line 1000000 w} ≤ 1253343628/10^12 :=
  (late_line paid _ (by norm_num)).trans EdenCalc.line810

theorem late102 (paid : TiltVerified) :
    law.real {w | 439102 ≤ point 1000000 w} ≤ 4959512103/10^12 :=
  (late_fixed paid _).trans EdenCalc.point102

theorem late165 (paid : TiltVerified) :
    law.real {w | 439165 ≤ point 1000000 w} ≤ 3660463391/10^12 :=
  (late_fixed paid _).trans EdenCalc.point165

theorem late800 (paid : TiltVerified) :
    law.real {w | 436800 ≤ line 1000000 w} ≤ 1199/10^12 :=
  (late_line paid _ (by norm_num)).trans EdenCalc.line_old

theorem late_old (paid : TiltVerified) :
    law.real {w | 440165 ≤ point 1000000 w} ≤ 30492937/10^12 :=
  (late_fixed paid _).trans EdenCalc.point_old

#print axioms EdenT2.late712
#print axioms EdenT2.late810
#print axioms EdenT2.late102
#print axioms EdenT2.late165
#print axioms EdenT2.late800
#print axioms EdenT2.late_old

end EdenT2
end

