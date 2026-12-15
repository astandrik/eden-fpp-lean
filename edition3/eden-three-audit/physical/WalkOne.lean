import WalkClaims
import ReviewOne
import InMean

/-! The original certificates on the edge set of the undirected graph. -/
open MeasureTheory
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem first :
    ∃! μ : ℝ, (3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
      2299097/1000000 ≤ 1/μ ∧ 1/μ ≤ 2601904/1000000) ∧
      Convergence μ := by
  obtain ⟨μ, ⟨bounds, lim⟩, _⟩ := EdenReviewOne.first
  have eq := EdenCommon.only_limit lim EdenShared.limit
  have h : Convergence μ := by
    apply (converge_iff μ).mpr
    refine ⟨lim, ?_⟩
    rw [eq]
    exact EdenShared.L1
  exact ⟨μ, ⟨bounds, h⟩, fun _ t ↦ unique t.2 h⟩

end EdenWalk

#check EdenWalk.first
#print axioms EdenWalk.first
