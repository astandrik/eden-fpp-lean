import MeanRows
import PointMean
import T2Raw

/-! No hypothesis about the finite mean or asymptotic convergence remains. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


theorem point_mean_upper :
    (∫ w, point 1000000 w ∂law) ≤ 437508362247/10^6 :=
  million_mean_of_side (side_mean _ (by norm_num [EdenCalc.cutoff]))

theorem mean :
    3843339737/10000 ≤ (∫ w, EdenTails.rawPoint 1000000 w ∂EdenTails.rawLaw) ∧
    (∫ w, EdenTails.rawPoint 1000000 w ∂EdenTails.rawLaw) ≤ 437508362247/10^6 := by
  rw [EdenTails.raw_mean]
  exact ⟨EdenTails.point_mean_lower,point_mean_upper⟩

#check EdenT2.mean
#print axioms EdenT2.point_mean_upper
#print axioms EdenT2.mean

end EdenT2
end

