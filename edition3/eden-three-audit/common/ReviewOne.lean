import EdenCommon
import PaperBounds

open MeasureTheory ProbabilityTheory OAI.PlanarFPP EdenCommon
namespace EdenReviewOne
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

theorem first : ∃! μ : ℝ, First μ ∧ Limit μ := by
  obtain ⟨μ,lo,hi,lim⟩ := EdenPaper.eden_fpp_time_constant_z2
  exact ⟨μ,⟨speeds lo hi,lim⟩,fun _ h ↦ only_limit h.2 lim⟩

theorem original_bounds : First (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex))) :=
  speeds EdenPaper.lower EdenPaper.upper

theorem target :
    1153/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 :=
  EdenPaper.strict

example : EdenBatch.Covered 0 6567 := EdenBatch.AllBlocks

end EdenReviewOne
#check EdenReviewOne.first
#check EdenReviewOne.original_bounds
#check EdenReviewOne.target
#print axioms EdenReviewOne.first
#print axioms EdenReviewOne.original_bounds
#print axioms EdenReviewOne.target
#print axioms EdenPaper.lower_data
#print axioms EdenBatch.AllBlocks
#print axioms EdenPaper.unique_limit
#print axioms EdenPaper.eden_fpp_time_constant_z2
