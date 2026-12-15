import WalkClaims
import ReviewThree
import InMean

/-! The sharpened certificates on the edge set of the undirected graph. -/
open MeasureTheory
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem third :
    ∃! μ : ℝ, (Real.log (100/59) / (4321247915177881/3147649367500000) ≤ μ ∧
      μ ≤ 1739813255/4000000043 ∧
      384334085775197/1000000000000000 < μ ∧ μ < 434953309074252/1000000000000000 ∧
      229909734938/100000000000 < 1/μ ∧ 1/μ < 260190297195/100000000000) ∧
      Convergence μ := by
  obtain ⟨μ, ⟨bounds, lim⟩, _⟩ := EdenReviewThree.third
  have eq := EdenCommon.only_limit lim EdenShared.limit
  have h : Convergence μ := by
    apply (converge_iff μ).mpr
    refine ⟨lim, ?_⟩
    rw [eq]
    exact EdenShared.L1
  exact ⟨μ, ⟨bounds, h⟩, fun _ t ↦ unique t.2 h⟩

theorem million : 384334085775197/1000000000 < ∫ w, point 1000000 w ∂law := by
  rw [mean]
  exact EdenReviewThree.mean

end EdenWalk

#check EdenWalk.third
#print axioms EdenWalk.third
#check EdenWalk.million
#print axioms EdenWalk.million
