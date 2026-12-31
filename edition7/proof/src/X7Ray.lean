import X7Scan
import X7GateMask

/-! A nonnegative combination of rays which all pass a right-hand filter
is a valid lower bound on that filter. The left filter is independent. -/
namespace Signed1329.Ray
open Finset Scan Raw1329.Gates
set_option autoImplicit false
set_option maxHeartbeats 3400000
set_option maxRecDepth 18000

def eligible (d v : ℕ) (f : Column) : Prop :=
  ∀ l : ℕ, admissible d l → member v (slide l) (code l) →
    0 ≤ ∑ k ∈ range (nx d), f k * weight d l k

theorem monotone {d v : ℕ} {f g : Column} (hf : eligible d v f)
    (h : ∀ k < nx d, f k ≤ g k) : eligible d v g := by
  intro l hl hv
  exact (hf l hl hv).trans (sum_le_sum fun k hk ↦
    mul_le_mul_of_nonneg_right (h k (mem_range.mp hk)) (weight_nonneg _ _ _))

theorem cone {d n v : ℕ} {f : Column} (rays : Matrix) (price : Column)
    (pos : ∀ s < n, eligible d v (rays s))
    (cost : ∀ s < n, 0 ≤ price s)
    (dom : ∀ i < nx d, ∑ s ∈ range n, rays s i * price s ≤ f i) :
    eligible d v f := by
  apply monotone _ dom
  intro l hl hv
  simp only [sum_mul]
  rw [sum_comm]
  refine sum_nonneg fun s hs ↦ ?_
  have t := mul_nonneg (pos s (mem_range.mp hs) l hl hv) (cost s (mem_range.mp hs))
  rw [sum_mul] at t
  simpa only [mul_right_comm (rays s _) (price s) (weight d l _)] using t

def reduced (d e L R : ℕ) (A : Matrix) : Prop :=
  ∀ l r : ℕ, admissible d l → admissible e r →
    member L (slide l) (code l) → member R (slide r) (code r) →
    0 ≤ ∑ i ∈ range (nx d), weight d l i *
      (∑ j ∈ range (nx e), A i j * weight e r j)

theorem admissible_lower {d v : ℕ} {f : Column}
    (tested : ∀ t < 875, ∀ s < 78+d, member v s t → 0 ≤ adjusted d f t s) :
    eligible d v f := by
  intro n hn hv
  exact le_trans (mul_nonneg unit_pos.le (tested _ (code_lt n) _ (slide_lt hn) hv)) (adjust_le d n f)

end Signed1329.Ray
#print axioms Signed1329.Ray.cone
#print axioms Signed1329.Ray.admissible_lower
