import PaperBounds

open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

example : EdenBatch.Covered 0 6567 := EdenBatch.AllBlocks

example : (3843339737:ℝ)/10000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPaper.lower

example : actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ (434953314:ℝ)/1000000000 :=
  EdenPaper.upper

example :
    (3843339737:ℝ)/10000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 :=
  EdenPaper.interval

example :
    ∃ μ : ℝ, 3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) :=
  EdenPaper.eden_fpp_time_constant_z2

example :
    ∃! μ : ℝ, 3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) :=
  EdenPaper.unique_limit

#check EdenBatch.AllBlocks
#check EdenPaper.lower
#check EdenPaper.lower_fine
#check EdenPaper.upper
#check EdenPaper.interval
#check EdenPaper.strict
#check EdenPaper.axis_limit
#check EdenPaper.eden_fpp_time_constant_z2
#check EdenPaper.unique_limit

#print axioms EdenBatch.AllBlocks
#print axioms EdenPaper.lower
#print axioms EdenPaper.lower_fine
#print axioms EdenPaper.upper
#print axioms EdenPaper.interval
#print axioms EdenPaper.strict
#print axioms EdenPaper.axis_limit
#print axioms EdenPaper.eden_fpp_time_constant_z2
#print axioms EdenPaper.unique_limit
