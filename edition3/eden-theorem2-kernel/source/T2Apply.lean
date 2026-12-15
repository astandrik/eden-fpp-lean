import T2Statement
import MeanClosed
import NumericalTails

/-! All analytic estimates are discharged here. The positive-tilt certificate
is supplied in the outer module through the single statement TiltVerified. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

open EdenT2

theorem expectation : Mean := EdenT2.mean

theorem early : P.real {w | L w ≤ 384326} ≤ 17615828/10^12 :=
  le_trans (EdenTails.raw_probability 1000000 (fun x _ ↦ x ≤ 384326)).le EdenTails.early326

theorem discharge (valid : TiltVerified) : Tails :=
  ⟨early,
    (EdenTails.raw_probability 1000000 (fun x _ ↦ 435712 ≤ x)).le.trans (late712 valid),
    (EdenTails.raw_probability 1000000 (fun _ x ↦ 439102 ≤ x)).le.trans (late102 valid),
    (EdenTails.raw_probability 1000000 (fun x _ ↦ 435810 ≤ x)).le.trans (late810 valid),
    (EdenTails.raw_probability 1000000 (fun _ x ↦ 439165 ≤ x)).le.trans (late165 valid)⟩

theorem of_prices (valid : TiltVerified) : Claim :=
  EdenTails.theorem2_raw (late712 valid) (late102 valid) (late810 valid)
    (late165 valid) point_mean_upper

theorem previous_of_prices (valid : TiltVerified) : Previous :=
  (EdenTails.previous (late800 valid) (late_old valid)).trans
    (EdenTails.raw_probability 1000000
      (fun l p ↦ (384327 ≤ l ∧ l ≤ 436800) ∧ (384327 ≤ p ∧ p ≤ 440165))).symm.le

theorem exact_of_prices (valid : TiltVerified) :
    995073164971466637122548/10^24 ≤ P.real
      {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧ (384326 ≤ T w ∧ T w ≤ 439165)} :=
  (EdenTails.joint_exact (late810 valid) (late165 valid)).trans
    (EdenTails.raw_probability 1000000
      (fun l p ↦ (384326 ≤ l ∧ l ≤ 435810) ∧ (384326 ≤ p ∧ p ≤ 439165))).symm.le

#print axioms EdenFiniteDistance.expectation
#print axioms EdenFiniteDistance.early
#print axioms EdenFiniteDistance.discharge
#print axioms EdenFiniteDistance.of_prices
#print axioms EdenFiniteDistance.previous_of_prices
#print axioms EdenFiniteDistance.exact_of_prices

end EdenFiniteDistance
end

