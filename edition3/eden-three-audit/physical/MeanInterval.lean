import MeanSlack
import MeanClosed
import EdenWalk

/-! An extra rounding check with the verified side mean and the same proof
of the Laplace estimate. The requested Theorem 2 keeps its original type. -/
open MeasureTheory ProbabilityTheory Real EdenAxis EdenMirror EdenGammaPaths EdenCalc
noncomputable section
namespace EdenSlack
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

theorem finite_mean : (∫ w, EdenCommon.T 1000000 w ∂EdenCommon.P) ≤ 43750757932/10^5 := by
  change (∫ w, EdenTails.rawPoint 1000000 w ∂EdenTails.rawLaw) ≤ _
  rw [EdenTails.raw_mean]
  have hz : 0 < z := by norm_num [z]
  have cap : 0 ≤ cutoff := by norm_num [cutoff]
  have low : 9998/10000 * exp (-z*a) ≤ ∫ w, exp (-z*U m H w) ∂law :=
    EdenCalc.mass.trans (EdenT2.clipped_neg m H cap hz.le (EdenT2.side_mean cutoff cap))
  apply EdenT2.mean_of_lower (point_moments _) hz
  refine price.trans (le_trans ?_ (EdenT2.point_lower m H hz.le))
  apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
  apply div_le_div_of_nonneg_right _ (by norm_num [H, z, b])
  exact pow_le_pow_left₀ (by positivity) low 2

theorem walk_mean :
    (∫ w, EdenWalk.point 1000000 w ∂EdenWalk.law) ≤ 43750757932/10^5 := by
  rw [EdenWalk.mean]
  exact finite_mean

end EdenSlack
end

#check EdenSlack.finite_mean
#check EdenSlack.walk_mean
#print axioms EdenSlack.finite_mean
#print axioms EdenSlack.walk_mean
