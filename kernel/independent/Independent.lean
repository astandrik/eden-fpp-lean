import PaperLower
import BatchProof
import AllBlocks

/-! Independent assembly. The paper's combined module is not imported.
Identify the existential limit supplied by the lower result by uniqueness of
real limits on a positive-mass event. Apply the upper comparison block by block. -/
namespace EdenIndependent
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem lower :
    (3843339737:ℝ)/10000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  (show (3843339737:ℝ)/10000000000 ≤ 384333973715964/1000000000000000 by norm_num).trans
    EdenPaper.lower_fine.le

theorem upper :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ (434953314:ℝ)/1000000000 := by
  apply EdenCap.upper_of_world
  intro j hj
  exact EdenBatch.accepted hj (EdenBatch.AllBlocks j (Nat.zero_le j) hj)

theorem joint :
    ∃ c : ℝ, 3843339737/10000000000 ≤ c ∧ c ≤ 434953314/1000000000 ∧
      ∀ᵐ t ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool => expMeasure 1),
        Tendsto (fun n : ℕ =>
          sInf {x : ℝ | ∃ d : List Step, (0 : Vertex) + displacement d = ((n:ℤ),0) ∧
            pathCost t (0 : Vertex) d = x} / (n:ℝ)) atTop (𝓝 c) := by
  obtain ⟨c, hc, h⟩ := EdenPaper.limit_lower
  refine ⟨c, hc, ?_, h⟩
  let _ : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
  have ht : ∀ᵐ t ∂EdenAxis.law,
      Tendsto (fun n : ℕ => passageTime t 0 ((n:ℤ), 0) / (n:ℝ)) atTop (𝓝 c) := h
  obtain ⟨t, h₁, h₂, h₃⟩ := (ht.and (EdenAxis.conv.and EdenAxis.ae_weights)).exists
  have eq : c = EdenAxis.mu := by
    refine tendsto_nhds_unique h₁ ?_
    simpa only [EdenAxis.point, EdenAxis.axis_scale, h₃] using h₂
  rw [eq]
  exact upper

end EdenIndependent
#check EdenIndependent.lower
#check EdenIndependent.upper
#check EdenIndependent.joint
#print axioms EdenIndependent.lower
#print axioms EdenIndependent.upper
#print axioms EdenIndependent.joint
