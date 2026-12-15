import CappedSide
import EdenCalcProof

/-! Transform the Laplace lower estimate into a mean upper bound at one million steps. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


theorem mean_of_lower {V : Sample → ℝ} (mom : Moments V) {z a : ℝ} (hz : 0 < z)
    (low : exp (-log (1+z)*a) ≤ ∫ w, exp (-z*V w) ∂law) :
    (∫ w, V w ∂law) ≤ a := by
  have hn : -z < 1 := by linarith
  have logUpper := mom.log_moment hn
  rw [sub_neg_eq_add] at logUpper
  have h := low.trans ((log_le_iff_le_exp ((exp_pos _).trans_le low)).mp logUpper)
  have neg := neg_neg_of_pos (log_pos (show 1 < 1+z by linarith))
  by_contra! fail
  exact (exp_le_exp.mp h).not_gt (mul_lt_mul_of_neg_left fail neg)

open EdenCalc in
theorem million_mean_of_side (bound : (∫ w, min cutoff (line m w) ∂law) ≤ a) :
    (∫ w, point 1000000 w ∂law) ≤ 437508362247/10^6 := by
  have hz : 0 < z := by norm_num [z]
  have low : 9998/10000 * exp (-z*a) ≤ (∫ w, exp (-z*U m H w) ∂law) :=
    EdenCalc.mass.trans (clipped_neg m H (by norm_num [cutoff]) hz.le bound)
  have step := point_lower m H hz.le
  apply mean_of_lower (point_moments _) hz
  refine EdenCalc.mean.trans (le_trans ?_ step)
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  apply div_le_div_of_nonneg_right _ (by norm_num [H,z,b])
  exact pow_le_pow_left₀ (by positivity) low 2

#print axioms EdenT2.million_mean_of_side

end EdenT2
end

