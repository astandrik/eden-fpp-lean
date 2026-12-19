import V6Lower
import AxisBounds

/-! Independent reading of the lower theorem on the undirected product space.
No upper certificate is imported. -/
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace V6LowerAudit

theorem exact_value : (401430268786:ℝ)/10^12 ≤ EdenAxis.mu := EdenSix.lower

theorem requested : (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) exact_value

theorem field :
    ∃! c : ℝ,
      (401430268786:ℝ)/10^12 ≤ c ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  ⟨EdenAxis.mu, ⟨exact_value, IndependentAxis.limits⟩,
    fun _ h ↦ IndependentAxis.identify h.2.1⟩

end V6LowerAudit

#check V6LowerAudit.exact_value
#check V6LowerAudit.requested
#check V6LowerAudit.field
#print axioms V6LowerAudit.exact_value
#print axioms V6LowerAudit.requested
#print axioms V6LowerAudit.field
