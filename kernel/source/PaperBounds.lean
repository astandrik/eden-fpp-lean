import PaperLower
import BatchProof
import AllBlocks

/-! The axial time constant in the original undirected exponential model.
Every inequality has a closed proof. The probability quantifier ranges over
uncorrected edge weights and the infimum includes arbitrary finite walks. -/
namespace EdenPaper
open OAI.PlanarFPP EdenAxis MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem upper :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 :=
  EdenBatch.upper EdenBatch.AllBlocks

theorem interval :
    (3843339737:ℝ)/10000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 :=
  ⟨lower, upper⟩

theorem strict :
    (1153:ℝ)/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 :=
  ⟨(by norm_num : (1153:ℝ)/3000 < 3843339737/10000000000).trans_le lower,
    upper.trans_lt (by norm_num)⟩

theorem axis_limit :
    ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
      Tendsto (fun n : ℕ ↦
        sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
          pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop
            (𝓝 (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) := by
  filter_upwards [EdenAxis.conv,EdenAxis.ae_weights] with w lim eq
  change Tendsto _ _ (𝓝 EdenAxis.mu)
  simpa only [point,axis_scale,eq,passageTime] using lim

/-- A single deterministic limit works almost surely. -/
theorem eden_fpp_time_constant_z2 :
    ∃ μ : ℝ, 3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) :=
  ⟨EdenAxis.mu, lower, upper, axis_limit⟩

theorem unique_limit :
    ∃! μ : ℝ, 3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) := by
  refine ⟨EdenAxis.mu, ⟨lower, upper, axis_limit⟩, ?_⟩
  rintro ν ⟨_, _, h⟩
  let _ : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
  have hw : ∀ᵐ τ ∂EdenAxis.law,
      Tendsto (fun n : ℕ ↦
        sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
          pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 ν) := h
  obtain ⟨w, hn, hm⟩ := (hw.and axis_limit).exists
  exact tendsto_nhds_unique hn hm

end EdenPaper
