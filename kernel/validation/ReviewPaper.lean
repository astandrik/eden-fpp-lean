import ReviewCore
import PaperBounds

/-! Additional literal tests for declarations only printed by PaperAudit. -/
namespace EdenReview.Paper
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

example : Real.log (100/59) / (13728496/10000000) ≤
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPaper.lower_log

example : (384333973715964:ℝ)/1000000000000000 <
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPaper.lower_fine

example : (1153:ℝ)/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < (87:ℝ)/200 :=
  EdenPaper.strict

example : ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
    Tendsto (fun n : ℕ ↦
      sInf {t : ℝ | ∃ ds : List Step, (0 : ℤ × ℤ) + displacement ds = ((n:ℤ),0) ∧
        pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop
      (𝓝 (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) :=
  EdenPaper.axis_limit

/-- Uniqueness of the limit itself. The upper and lower inequalities are
not needed to identify the deterministic constant supplied by the paper. -/
theorem identifies_witness :
    ∃! c : ℝ,
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦ time τ n / (n:ℝ)) atTop (𝓝 c) := by
  refine ⟨actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)), ?_, ?_⟩
  · simpa only [time_eq, passageTime] using EdenPaper.axis_limit
  · intro c h
    exact any_limit h

end EdenReview.Paper

#print axioms EdenPaper.lower_log
#print axioms EdenPaper.lower_fine
#print axioms EdenPaper.strict
#print axioms EdenPaper.axis_limit
#print axioms EdenReview.Paper.identifies_witness
