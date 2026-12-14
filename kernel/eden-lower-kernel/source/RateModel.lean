import Rate13

/-! The same two Boolean checks imply the bound for a single deterministic
limit in the original product probability space. -/
namespace EdenVerify
open EdenAxis EdenFinal EdenLower.IntScan OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology

theorem upper_of_check (U : Full) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (hi : upperCheck U V W = true) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  obtain ⟨T,sl,b,cmp⟩ := upper_sound U V W hi
  obtain ⟨L,conv,_,hu⟩ := policy13 T V W sl b
  exact (upper_of_blocks _ cmp L conv).trans hu

theorem model_of_checks (g f R : ITables) (U : Full) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (lo : checkAll g f R = true) (hi : upperCheck U V W = true) :
    ∃ μ : ℝ, 3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) := by
  obtain ⟨low, high⟩ := interval_of_checks g f R U V W lo hi
  refine ⟨EdenAxis.mu,low,high,?_⟩
  filter_upwards [EdenAxis.conv,EdenAxis.ae_weights] with w lim eq
  simpa only [point,axis_scale,eq,passageTime] using lim

end EdenVerify
#check EdenVerify.model_of_checks
#print axioms EdenVerify.upper_of_check
#print axioms EdenVerify.model_of_checks
