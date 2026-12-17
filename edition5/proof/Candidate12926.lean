import ArticleV5

/- The strict endpoints for the numerical interval in proposal 12926.
The left endpoint follows from the stronger G01 proof. This is a client
of ArticleV5, not a formalization of the original lower algorithm. -/
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000

namespace Candidate12926
theorem strict :
    (400137598881 : ℝ) / 10^12 < EdenAxis.mu ∧
    EdenAxis.mu < 409916939894 / 10^12 :=
  ⟨lt_trans (by norm_num) EdenFive.lower, EdenFive.upper12926⟩

theorem physical :
    ∃! c : ℝ, (400137598881 : ℝ) / 10^12 < c ∧ c < 409916939894 / 10^12 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  ⟨EdenAxis.mu, ⟨strict.1, strict.2, IndependentAxis.limits⟩,
    fun _ hc ↦ IndependentAxis.identify hc.2.2.1⟩
end Candidate12926

#check Candidate12926.strict
#check Candidate12926.physical
#print axioms Candidate12926.strict
#print axioms Candidate12926.physical
