import X6Upper
import AxisBounds

/-! Independent literal consumer for the certified upper endpoint on the
product law of rate-one exponential weights on unoriented lattice edges. -/
noncomputable section
namespace EdenUpperReview
open MeasureTheory Filter
open scoped Topology
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 3200000

theorem exact_price : EdenAxis.mu ≤
    (100000000000000000:ℝ) / 244506386786418781 := EdenUpper1184.upper

theorem exact_limit :
    ∃! c : ℝ, c ≤ (100000000000000000:ℝ) / 244506386786418781 ∧
      c < 408987271516 / (1000000000000:ℝ) ∧
      (∀ᵐ w ∂IndependentAxis.law,
        Tendsto (fun n : ℕ ↦ IndependentAxis.passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ IndependentAxis.passage n w / (n:ℝ))
        IndependentAxis.law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |IndependentAxis.passage n w / (n:ℝ) - c|
        ∂IndependentAxis.law) atTop (𝓝 0) := by
  refine ⟨EdenAxis.mu, ⟨exact_price, ?_, IndependentAxis.limits⟩,
    fun _ h ↦ IndependentAxis.identify h.2.2.1⟩
  exact exact_price.trans_lt (by norm_num)

end EdenUpperReview
#check EdenUpperReview.exact_price
#check EdenUpperReview.exact_limit
#print axioms EdenUpperReview.exact_price
#print axioms EdenUpperReview.exact_limit
