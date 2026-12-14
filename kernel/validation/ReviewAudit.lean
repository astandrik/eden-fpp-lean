import ReviewSharp
import ReviewPaper

/-! Literal tests using a path cost recursion and edge keys written independently
of the paper statement. All declarations are imported from closed proofs. -/
open EdenReview OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

example :
    ∃ c : ℝ, 3843339737/10000000000 ≤ c ∧ c ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : ℤ × ℤ) + (ds.map move).sum = ((n:ℤ),0) ∧
            cost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 c) :=
  EdenReview.literal

example : ∃! c : ℝ,
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦ time τ n / (n:ℝ)) atTop (𝓝 c) :=
  EdenReview.Paper.identifies_witness

/-- The reciprocal is taken at the deterministic positive limit. -/
theorem EdenReview.axis_speed :
    (22990973233:ℝ)/10000000000 <
        1 / actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    1 / actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) <
        26019037306/10000000000 := by
  obtain ⟨hl,hu⟩ := sharp_speed _ EdenPaper.lower_fine reviewed_upper
  exact ⟨(by norm_num : (22990973233:ℝ)/10000000000 < 1000000000/434953314).trans_le hl,
    hu.trans (by norm_num)⟩

example : (22990973233:ℝ)/10000000000 <
        1 / actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    1 / actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) <
        26019037306/10000000000 :=
  EdenReview.axis_speed

#check EdenReview.reviewed_result
#check EdenReview.literal
#check EdenReview.Paper.identifies_witness
#check EdenReview.axis_speed
#print axioms EdenReview.raw_limit
#print axioms EdenReview.reviewed_result
#print axioms EdenReview.literal
#print axioms EdenReview.Paper.identifies_witness
#print axioms EdenReview.axis_speed
#print axioms EdenPaper.eden_fpp_time_constant_z2
