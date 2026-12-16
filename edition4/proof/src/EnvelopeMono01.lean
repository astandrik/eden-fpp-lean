import PriceEnvelope

/-! Monotonicity of the signed envelope under coordinatewise interval inclusion. -/

namespace EdenPrice
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000

private theorem mono_main (m r M R z : ℤ) (h : |m-M| + r ≤ R) :
    m*z + r*|z| ≤ M*z + R*|z| := by
  calc
    _ = M*z + ((m-M)*z + r*|z|) := by ring
    _ ≤ M*z + (|(m-M)*z| + r*|z|) :=
      add_le_add le_rfl (add_le_add (le_abs_self _) le_rfl)
    _ ≤ _ := by
      rw [abs_mul, ← add_mul]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_right h (abs_nonneg _))

private theorem mono_abs (I : Finset ℕ) (m r M R z : ℕ → ℤ)
    (h : ∀ i ∈ I, |m i - M i| + r i ≤ R i) :
    |∑ i ∈ I, m i * z i| + ∑ i ∈ I, r i * |z i| ≤
    |∑ i ∈ I, M i * z i| + ∑ i ∈ I, R i * |z i| := by
  have e : ∑ i ∈ I, m i * z i =
      (∑ i ∈ I, M i * z i) + ∑ i ∈ I, (m i-M i)*z i := by
    simp_rw [sub_mul]
    rw [sum_sub_distrib]
    ring
  rw [e]
  refine le_trans (add_le_add (abs_add_le _ _) le_rfl) ?_
  rw [add_assoc]
  refine add_le_add le_rfl (le_trans (add_le_add (abs_sum_le_sum_abs _ _) le_rfl) ?_)
  rw [← sum_add_distrib]
  refine sum_le_sum fun i hi ↦ ?_
  rw [abs_mul, ← add_mul]
  exact mul_le_mul_of_nonneg_right (h i hi) (abs_nonneg _)

private theorem contact_flip (I J : Finset ℕ) (A : ℕ → ℕ → ℤ) (m n : ℕ → ℤ) :
    contact I J A m n = contact J I (fun j i ↦ A i j) n m := by
  unfold contact
  rw [sum_comm]
  refine sum_congr rfl fun j _ ↦ sum_congr rfl fun i _ ↦ ?_
  ring

private theorem envelope_flip (I J : Finset ℕ) (A : ℕ → ℕ → ℤ)
    (m r n s : ℕ → ℤ) :
    envelope I J A m r n s = envelope J I (fun j i ↦ A i j) n s m r := by
  unfold envelope
  rw [contact_flip I J A, contact_flip I J (fun i j ↦ |A i j|)]
  simp only [mul_comm]
  ring

private theorem envelope_grouped (I J : Finset ℕ) (A : ℕ → ℕ → ℤ)
    (m r n s : ℕ → ℤ) :
    envelope I J A m r n s =
      (∑ i ∈ I, (m i * (∑ j ∈ J, A i j * n j) + r i * |∑ j ∈ J, A i j * n j|)) +
      ∑ j ∈ J, s j * (|∑ i ∈ I, m i * A i j| + ∑ i ∈ I, r i * |A i j|) := by
  have main : contact I J A m n = ∑ i ∈ I, m i * (∑ j ∈ J, A i j * n j) := by
    unfold contact
    simp_rw [mul_sum, mul_assoc]
  have cross : contact I J (fun i j ↦ |A i j|) r s =
      ∑ j ∈ J, s j * (∑ i ∈ I, r i * |A i j|) := by
    unfold contact
    rw [sum_comm]
    refine sum_congr rfl fun j _ ↦ ?_
    rw [mul_sum]
    refine sum_congr rfl fun i _ ↦ ?_
    ring
  rw [envelope, main, cross, sum_add_distrib]
  simp_rw [mul_add, sum_add_distrib]
  simp only [mul_comm]
  ring

private theorem envelope_le_left (I J : Finset ℕ) (A : ℕ → ℕ → ℤ)
    (m r M R n s : ℕ → ℤ)
    (hl : ∀ i ∈ I, |m i-M i| + r i ≤ R i) (hs : ∀ j ∈ J, 0 ≤ s j) :
    envelope I J A m r n s ≤ envelope I J A M R n s := by
  rw [envelope_grouped, envelope_grouped]
  apply add_le_add
  · exact sum_le_sum fun i hi ↦ mono_main _ _ _ _ _ (hl i hi)
  · exact sum_le_sum fun j hj ↦ mul_le_mul_of_nonneg_left
      (mono_abs I m r M R (fun i ↦ A i j) hl) (hs j hj)

/-- A successful comparison on a larger box also certifies every enclosed box.
The signed linear terms are kept intact until the center displacement is bounded. -/
theorem envelope_mono01 (I J : Finset ℕ) (A : ℕ → ℕ → ℤ)
    (m r n s M R N S : ℕ → ℤ)
    (hr : ∀ i ∈ I, 0 ≤ r i) (hs : ∀ j ∈ J, 0 ≤ s j)
    (hl : ∀ i ∈ I, |m i-M i| + r i ≤ R i)
    (hk : ∀ j ∈ J, |n j-N j| + s j ≤ S j) :
    envelope I J A m r n s ≤ envelope I J A M R N S := by
  refine (envelope_le_left I J A m r M R n s hl hs).trans ?_
  rw [envelope_flip I J A M R n s, envelope_flip I J A M R N S]
  exact envelope_le_left _ _ _ _ _ _ _ _ _ hk fun i hi ↦
    (add_nonneg (abs_nonneg _) (hr i hi)).trans (hl i hi)

end EdenPrice

#print axioms EdenPrice.envelope_mono01
