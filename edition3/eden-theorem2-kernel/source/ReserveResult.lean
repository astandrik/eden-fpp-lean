import T2Apply
import ReserveNumbers

/-! Quantify the slack on the same events. The threshold-specific calculation
also suffices if one retains the older drift rate at the old thresholds. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

open EdenT2 EdenT2.Reserve EdenTails
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

theorem stronger_of_prices (paid : TiltVerified) :
    995226630050/10^12 ≤ P.real {w | 384326 ≤ L w ∧ L w ≤ 435712} ∧
    995142610811/10^12 ≤ P.real {w | 384326 ≤ T w ∧ T w ≤ 439102} ∧
    995213141310/10^12 ≤ P.real {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧
        (384326 ≤ T w ∧ T w ≤ 439165)} ∧
    999910001189/10^12 ≤ P.real {w | (384327 ≤ L w ∧ L w ≤ 436800) ∧
        (384327 ≤ T w ∧ T w ≤ 440165)} := by
  refine ⟨?_,?_,?_,?_⟩
  · have e := interval_of_tails _ early326 (l435712 paid)
    exact le_trans (by norm_num) (e.trans
      (raw_probability 1000000 (fun x _ ↦ 384326 ≤ x ∧ x ≤ 435712)).symm.le)
  · have earlyP : EdenAxis.law.real {w | EdenAxis.point 1000000 w ≤ 384326} ≤
        17615828/10^12 := by
      exact (measureReal_mono (fun w h ↦ le_trans (EdenAxis.cover 1000000 w) h)).trans early326
    have e := interval_of_tails _ earlyP (p439102 paid)
    exact le_trans (by norm_num) (e.trans
      (raw_probability 1000000 (fun _ x ↦ 384326 ≤ x ∧ x ≤ 439102)).symm.le)
  · have e := joint_of_tails early326 (l435810 paid) (p439165 paid) (by norm_num) (by norm_num)
    exact le_trans (by norm_num) (e.trans (raw_probability 1000000
      (fun l p ↦ (384326 ≤ l ∧ l ≤ 435810) ∧ (384326 ≤ p ∧ p ≤ 439165))).symm.le)
  · have e := joint_of_tails early327 (l436800 paid) (p440165 paid) (by norm_num) (by norm_num)
    exact le_trans (by norm_num) (e.trans (raw_probability 1000000
      (fun l p ↦ (384327 ≤ l ∧ l ≤ 436800) ∧ (384327 ≤ p ∧ p ≤ 440165))).symm.le)

theorem comparison_of_prices (paid : TiltVerified) :
    999888430577/10^12 ≤ P.real {w |
        (384327 ≤ L w ∧ L w ≤ 436800) ∧ (384327 ≤ T w ∧ T w ≤ 440165)} := by
  have e := joint_of_tails original_rate (late800 paid) (late_old paid) (by norm_num) (by norm_num)
  exact le_trans (by norm_num) (e.trans (raw_probability 1000000
    (fun l p ↦ (384327 ≤ l ∧ l ≤ 436800) ∧ (384327 ≤ p ∧ p ≤ 440165))).symm.le)

#print axioms EdenFiniteDistance.stronger_of_prices
#print axioms EdenFiniteDistance.comparison_of_prices

end EdenFiniteDistance
end

