import Velocity7
import Detour7
import ArticleV7

/-! The numerical result for two spatially defined frontiers. -/
noncomputable section
namespace V7Front
open Filter MeasureTheory IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 35000

theorem speed_interval :
    ∃! v : ℝ,
      (244709069338783178:ℝ)/10^17 ≤ v ∧ v ≤ (10:ℝ)^14/40169171120966 ∧
      (∀ᵐ w ∂law,
        Tendsto (fun t : ℝ ↦ (extent (axis w) t : ℝ)/t) atTop (𝓝 v) ∧
        Tendsto (fun t : ℝ ↦ (extent (front w) t : ℝ)/t) atTop (𝓝 v)) := by
  refine ⟨1/EdenAxis.mu,⟨?_,?_,actual⟩,fun _ h ↦ identifies h.2.2⟩
  · exact le_trans (by norm_num)
      (one_div_le_one_div_of_le EdenDistance.mu_pos EdenArticle7.upper)
  · exact le_trans (one_div_le_one_div_of_le (by norm_num : (0:ℝ)<40169171120966/10^14)
      EdenArticle7.lower) (by norm_num)

end V7Front
#check V7Front.speed_interval
#print axioms V7Front.speed_interval
