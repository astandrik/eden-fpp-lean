import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! A finite contact upper bound preserving cancellations in the two first-order terms. -/

namespace EdenPrice

set_option autoImplicit false
set_option maxHeartbeats 800000

variable {R ι κ : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable (I : Finset ι) (J : Finset κ)

/-- Signed contact on finite sets of level-channel coordinates. -/
def contact (A : ι → κ → R) (x : ι → R) (y : κ → R) : R :=
  ∑ i ∈ I, ∑ j ∈ J, x i * A i j * y j

/-- Upper envelope of two coordinate boxes. The first-order signs cancel before taking abs. -/
def envelope (A : ι → κ → R) (m r : ι → R) (n s : κ → R) : R :=
  contact I J A m n +
    (∑ i ∈ I, r i * |∑ j ∈ J, A i j * n j|) +
    (∑ j ∈ J, |∑ i ∈ I, m i * A i j| * s j) +
    contact I J (fun i j ↦ |A i j|) r s

/-- One successful comparison covers a Cartesian product of message sets. -/
theorem contact_le_envelope (A : ι → κ → R) (x m r : ι → R) (y n s : κ → R)
    (hx : ∀ i ∈ I, |x i - m i| ≤ r i) (hy : ∀ j ∈ J, |y j - n j| ≤ s j) :
    contact I J A x y ≤ envelope I J A m r n s := by
  have col : (∑ j ∈ J, (∑ i ∈ I, m i * A i j) * (y j - n j)) =
      ∑ i ∈ I, ∑ j ∈ J, m i * A i j * (y j - n j) := by
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
  have expansion : contact I J A x y =
      contact I J A m n +
      (∑ i ∈ I, (x i - m i) * (∑ j ∈ J, A i j * n j)) +
      (∑ j ∈ J, (∑ i ∈ I, m i * A i j) * (y j - n j)) +
      contact I J A (fun i ↦ x i - m i) (fun j ↦ y j - n j) := by
    rw [col]
    unfold contact
    simp_rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ ?_
    ring
  rw [expansion]
  unfold envelope
  refine add_le_add (add_le_add (add_le_add le_rfl ?_) ?_) ?_
  · refine Finset.sum_le_sum fun i hi ↦ (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_right (hx i hi) (abs_nonneg _)
  · refine Finset.sum_le_sum fun j hj ↦ (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hy j hj) (abs_nonneg _)
  · unfold contact
    refine Finset.sum_le_sum fun i hi ↦ Finset.sum_le_sum fun j hj ↦ (le_abs_self _).trans ?_
    rw [abs_mul, abs_mul]
    exact mul_le_mul (mul_le_mul_of_nonneg_right (hx i hi) (abs_nonneg _)) (hy j hj)
      (abs_nonneg _) (mul_nonneg ((abs_nonneg _).trans (hx i hi)) (abs_nonneg _))

/-- Uniform entrywise rounding of the matrix is charged only on the actual inputs. -/
theorem contact_round (A B : ι → κ → R) (x : ι → R) (y : κ → R) (ε : R)
    (h : ∀ i ∈ I, ∀ j ∈ J, |A i j - B i j| ≤ ε) :
    contact I J A x y ≤ contact I J B x y +
      (∑ i ∈ I, |x i|) * ε * (∑ j ∈ J, |y j|) := by
  unfold contact
  rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun i hi ↦ ?_
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun j hj ↦ ?_
  have he : x i * A i j * y j =
      x i * B i j * y j + x i * (A i j - B i j) * y j := by ring
  rw [he]
  refine add_le_add le_rfl ((le_abs_self _).trans ?_)
  rw [abs_mul, abs_mul]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (h i hi j hj) (abs_nonneg _)) (abs_nonneg _)

end EdenPrice

#check EdenPrice.contact_le_envelope
#check EdenPrice.contact_round
#print axioms EdenPrice.contact_le_envelope
#print axioms EdenPrice.contact_round
