import PeakClosed
import Improved

/-! Theorem 3. Both bounds concern the same deterministic limit. -/
namespace EdenRevision
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem interval :
    Real.log (100/59) / (4321247915177881/3147649367500000) ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 :=
  ⟨sharp_lower, Tight.upper⟩

theorem decimal_interval :
    (384334085775197:ℝ)/1000000000000000 <
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) <
      434953309074252/1000000000000000 :=
  ⟨decimal_lower, Tight.upper.trans_lt (by norm_num)⟩

theorem million_mean :
    (384334085775197:ℝ)/1000000000 <
      ∫ τ, passageTime τ 0 ((1000000:ℤ),0) ∂Measure.infinitePi
        (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1) := by
  have h := point_mean_lower 1000000 (by decide) decimal_lower
  norm_num only [Nat.cast_ofNat] at h
  exact lt_of_eq_of_lt (by norm_num) h

theorem strong :
    ∃! μ : ℝ, Real.log (100/59) / (4321247915177881/3147649367500000) ≤ μ ∧
        μ ≤ 1739813255/4000000043 ∧
        384334085775197/1000000000000000 < μ ∧ μ < 434953309074252/1000000000000000 ∧
        229909734938/100000000000 < 1/μ ∧ 1/μ < 260190297195/100000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) := by
  obtain ⟨low, high, slow, fast⟩ := numerical _ sharp_lower Tight.upper
  refine ⟨actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)),
    ⟨sharp_lower, Tight.upper, low, high, slow, fast, limit⟩, ?_⟩
  rintro c ⟨_,_,_,_,_,_,h⟩
  exact uniqueness h

end EdenRevision
