import EdenCommon
import TheoremThree

open MeasureTheory ProbabilityTheory OAI.PlanarFPP EdenCommon
namespace EdenReviewThree
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

theorem third : ∃! μ : ℝ, Third μ ∧ Limit μ := by
  obtain ⟨μ,⟨lo,hi,dl,du,r,s,lim⟩,_⟩ := EdenRevision.strong
  exact ⟨μ,⟨⟨lo,hi,dl,du,r,s⟩,lim⟩,fun _ h ↦ only_limit h.2 lim⟩

theorem exact_bounds :
    Real.log (100/59) / (4321247915177881/3147649367500000) ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 :=
  EdenRevision.interval

theorem mean : 384334085775197/1000000000 < ∫ w, T 1000000 w ∂P :=
  EdenRevision.million_mean

example : Tight.Complete 0 6567 := Tight.AllMargins

end EdenReviewThree
#check EdenReviewThree.third
#check EdenReviewThree.exact_bounds
#check EdenReviewThree.mean
#print axioms EdenReviewThree.third
#print axioms EdenReviewThree.exact_bounds
#print axioms EdenReviewThree.mean
#print axioms EdenRevision.sharp_lower
#print axioms Tight.upper
#print axioms Tight.AllMargins
#print axioms Quinn7463.checked
#print axioms Quinn7463.same
#print axioms EdenRevision.strong
