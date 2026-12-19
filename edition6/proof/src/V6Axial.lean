import BandMillion
import RectLimit
import RectExact

/-! The product field is on the edges of the unoriented simple graph.
The rate, a.s. limit, and L¹ limit all use the very same number. -/
noncomputable section
namespace EdenSix.Consequences
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem identify_rate
    (left : (401430268786:ℝ)/10^12 ≤ EdenAxis.mu)
    (right : EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781) :
    ∃! c : ℝ,
      (401430268786:ℝ)/10^12 ≤ c ∧
      c ≤ (10^17:ℝ)/244506386786418781 ∧
      (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
      1/c ≤ (10^12:ℝ)/401430268786 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) := by
  have pos : 0 < EdenAxis.mu := lt_of_lt_of_le (by norm_num) left
  refine ⟨EdenAxis.mu,⟨left,right,?_,?_,IndependentAxis.limits⟩,?_⟩
  · rw [le_div_iff₀ pos]
    linarith only [right]
  · rw [div_le_iff₀ pos]
    linarith only [left]
  exact fun _ hc ↦ IndependentAxis.identify hc.2.2.2.2.1

theorem effective (r L : ℕ) (h : 16*(r+1)*4^r ≤ L) :
    (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (EdenRect.compute L : ℝ) := by
  rw [EdenRect.correct]
  exact EdenRect.effective r L h

theorem converges :
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 EdenAxis.mu) := by
  simp_rw [EdenRect.correct]
  exact EdenRect.converges

end EdenSix.Consequences

#print axioms EdenSix.Consequences.identify_rate
#print axioms EdenSix.Consequences.effective
#print axioms EdenSix.Consequences.converges
