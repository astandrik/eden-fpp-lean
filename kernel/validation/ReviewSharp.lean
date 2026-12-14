import ReviewCore
import BatchProof
import AllBlocks

/-! Independent assembly for the direct law test. PaperBounds and Independent
are intentionally absent from the imports. -/
namespace EdenReview
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem reviewed_upper :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ (434953314:ℝ)/1000000000 :=
  EdenBatch.upper EdenBatch.AllBlocks

theorem reviewed_result :
    ∃! c : ℝ, 384333973715964/1000000000000000 < c ∧ c ≤ 434953314/1000000000 ∧
      1153/3000 < c ∧ c < 87/200 ∧
      1000000000/434953314 ≤ 1/c ∧ 1/c < 1000000000000000/384333973715964 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        (∀ e, 0 < τ e) ∧
        Tendsto (fun n : ℕ ↦ time τ n / (n:ℝ)) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ (n:ℝ) / time τ n) atTop (𝓝 (1/c)) := by
  obtain ⟨hl,hu⟩ := sharp_speed _ EdenPaper.lower_fine reviewed_upper
  have lower := (by norm_num :
    (1153:ℝ)/3000 < 384333973715964/1000000000000000).trans EdenPaper.lower_fine
  have upper := reviewed_upper.trans_lt (by norm_num : (434953314:ℝ)/1000000000 < 87/200)
  refine ⟨_, ⟨EdenPaper.lower_fine, reviewed_upper, lower, upper, hl, hu, raw_limit⟩, ?_⟩
  rintro c ⟨_,_,_,_,_,_,h⟩
  apply any_limit
  filter_upwards [h] with τ hτ
  exact hτ.2.1

/-- Literal law, anchor, direction, infimum, normalization and both printed endpoints.
The path definition uses the four explicit edge indices from ReviewCore. -/
theorem literal :
    ∃ c : ℝ, 3843339737/10000000000 ≤ c ∧ c ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : ℤ × ℤ) + (ds.map move).sum = ((n:ℤ),0) ∧
            cost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 c) := by
  obtain ⟨c,⟨lo,hi,_,_,_,_,h⟩,_⟩ := reviewed_result
  refine ⟨c, ?_, hi, ?_⟩
  · exact (by norm_num : (3843339737:ℝ)/10000000000 ≤
      384333973715964/1000000000000000).trans lo.le
  · filter_upwards [h] with τ hτ
    exact hτ.2.1

end EdenReview

#print axioms EdenReview.reviewed_upper
#print axioms EdenReview.reviewed_result
#print axioms EdenReview.literal
