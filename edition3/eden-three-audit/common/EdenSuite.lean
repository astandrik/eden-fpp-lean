import ReviewTwo
import InMean
import ReviewThree

open MeasureTheory ProbabilityTheory OAI.PlanarFPP EdenCommon
open Filter
open scoped Topology
namespace EdenSuite
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

/-- One product law and one almost-sure limit for all three statements.
The sharper time-constant result implies the original interval and speed. -/
theorem all_results :
    (∃! μ : ℝ, First μ ∧ Third μ ∧ Limit μ) ∧ Second ∧ Five ∧
      384334085775197/1000000000 < ∫ w, T 1000000 w ∂P := by
  obtain ⟨μ,⟨h,lim⟩,_⟩ := EdenReviewThree.third
  exact ⟨⟨μ,⟨inclusion h,h,lim⟩,fun _ t ↦ only_limit t.2.2 lim⟩,
    EdenReviewTwo.second,EdenReviewTwo.five,EdenReviewThree.mean⟩

/-- The deterministic limit in the three statements also gives L¹ convergence. -/
theorem mean_convergence :
    ∃! μ : ℝ, First μ ∧ Third μ ∧ Limit μ ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |T n w / n - μ| ∂P) atTop (𝓝 0) := by
  obtain ⟨μ,⟨h,lim⟩,_⟩ := EdenReviewThree.third
  have hm := EdenCommon.only_limit lim EdenShared.limit
  refine ⟨μ,⟨inclusion h,h,lim,?_⟩,fun _ q ↦ only_limit q.2.2.1 lim⟩
  rw [hm]
  exact EdenShared.L1

end EdenSuite
#check EdenSuite.all_results
#print axioms EdenSuite.all_results

#check EdenSuite.mean_convergence
#print axioms EdenSuite.mean_convergence
