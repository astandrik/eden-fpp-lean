import SpreadBlock01

/-! Entrywise matrix uncertainty over a full pair of coordinate boxes. -/

namespace EdenPrice
open Finset
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

private theorem linear_spread (I : Finset ℕ) (x a b e : ℕ → ℤ)
    (err : ∀ i ∈ I, |a i - b i| ≤ e i) :
    |∑ i ∈ I, a i * x i| ≤ |∑ i ∈ I, b i * x i| + ∑ i ∈ I, e i * |x i| := by
  have eq : ∑ i ∈ I, a i * x i =
      (∑ i ∈ I, b i * x i) + ∑ i ∈ I, (a i - b i) * x i := by
    simp_rw [sub_mul]
    rw [sum_sub_distrib]
    ring
  rw [eq]
  refine (abs_add_le _ _).trans (add_le_add le_rfl ((abs_sum_le_sum_abs _ _).trans ?_))
  refine sum_le_sum fun i hi ↦ ?_
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_right (err i hi) (abs_nonneg _)

/-- The error uses the actual magnitudes of both placed boxes; there is no
uniform replacement of either coordinate by a worst-case scalar bound. -/
theorem envelope_spread01 (I J : Finset ℕ) (A C Δ : ℕ → ℕ → ℤ)
    (m r n s : ℕ → ℤ) (hr : ∀ i ∈ I, 0 ≤ r i) (hs : ∀ j ∈ J, 0 ≤ s j)
    (err : ∀ i ∈ I, ∀ j ∈ J, |A i j - C i j| ≤ Δ i j) :
    envelope I J A m r n s ≤ envelope I J C m r n s +
      contact I J Δ (fun i ↦ |m i| + r i) (fun j ↦ |n j| + s j) := by
  let u := fun i ↦ |m i|
  let v := fun j ↦ |n j|
  have main : contact I J A m n ≤ contact I J C m n + contact I J Δ u v := by
    unfold contact
    rw [← sum_add_distrib]
    refine sum_le_sum fun i hi ↦ ?_
    rw [← sum_add_distrib]
    refine sum_le_sum fun j hj ↦ ?_
    have e : m i * A i j * n j =
        m i * C i j * n j + m i * (A i j - C i j) * n j := by ring
    rw [e]
    refine add_le_add le_rfl ((le_abs_self _).trans ?_)
    rw [abs_mul, abs_mul]
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (err i hi j hj) (abs_nonneg _)) (abs_nonneg _)
  have row :
      ∑ i ∈ I, r i * |∑ j ∈ J, A i j * n j| ≤
      (∑ i ∈ I, r i * |∑ j ∈ J, C i j * n j|) + contact I J Δ r v := by
    unfold contact
    rw [← sum_add_distrib]
    refine sum_le_sum fun i hi ↦ ?_
    refine (mul_le_mul_of_nonneg_left (linear_spread J n (A i) (C i) (Δ i) (err i hi))
      (hr i hi)).trans ?_
    rw [mul_add, mul_sum]
    simp only [v, mul_assoc, le_refl]
  have col :
      ∑ j ∈ J, |∑ i ∈ I, m i * A i j| * s j ≤
      (∑ j ∈ J, |∑ i ∈ I, m i * C i j| * s j) + contact I J Δ u s := by
    unfold contact
    rw [sum_comm, ← sum_add_distrib]
    refine sum_le_sum fun j hj ↦ ?_
    have step := mul_le_mul_of_nonneg_right
      (linear_spread I m (fun i ↦ A i j) (fun i ↦ C i j) (fun i ↦ Δ i j)
        (fun i hi ↦ err i hi j hj)) (hs j hj)
    rw [add_mul, sum_mul] at step
    simpa only [u, mul_comm] using step
  have cross :
      contact I J (fun i j ↦ |A i j|) r s ≤
      contact I J (fun i j ↦ |C i j|) r s + contact I J Δ r s := by
    unfold contact
    rw [← sum_add_distrib]
    refine sum_le_sum fun i hi ↦ ?_
    rw [← sum_add_distrib]
    refine sum_le_sum fun j hj ↦ ?_
    have step : |A i j| ≤ |C i j| + Δ i j := by
      have hb := abs_sub_le (A i j) (C i j) 0
      simp only [sub_zero] at hb
      rw [add_comm]
      exact hb.trans (add_le_add (err i hi j hj) le_rfl)
    rw [← add_mul, ← mul_add]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left step (hr i hi)) (hs j hj)
  have expansion :
      contact I J Δ (fun i ↦ |m i| + r i) (fun j ↦ |n j| + s j) =
        contact I J Δ u v + contact I J Δ r v + contact I J Δ u s + contact I J Δ r s := by
    unfold contact u v
    simp_rw [← sum_add_distrib]
    refine sum_congr rfl fun i _ ↦ sum_congr rfl fun j _ ↦ ?_
    ring
  rw [expansion]
  refine le_trans (add_le_add (add_le_add (add_le_add main row) col) cross) ?_
  unfold envelope
  exact le_of_eq (by ring)

private theorem twice_contact (I J : Finset ℕ) (A : ℕ → ℕ → ℤ) (m n : ℕ → ℤ) :
    contact I J (fun i j ↦ 2 * A i j) m n = 2 * contact I J A m n := by
  unfold contact
  rw [mul_sum]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [mul_sum]
  refine sum_congr rfl fun j _ ↦ ?_
  ring

theorem twice_envelope01 (I J : Finset ℕ) (A : ℕ → ℕ → ℤ) (m r n s : ℕ → ℤ) :
    envelope I J (fun i j ↦ 2 * A i j) m r n s = 2 * envelope I J A m r n s := by
  have l (i : ℕ) : (∑ j ∈ J, 2 * A i j * n j) = 2 * (∑ j ∈ J, A i j * n j) := by
    simp_rw [mul_sum, mul_assoc]
  have z (j : ℕ) : (∑ i ∈ I, m i * (2 * A i j)) = 2 * (∑ i ∈ I, m i * A i j) := by
    rw [mul_sum]
    refine sum_congr rfl fun i _ ↦ ?_
    ring
  unfold envelope
  simp_rw [l, z, abs_mul, abs_of_pos (by decide : (0 : ℤ) < 2)]
  rw [twice_contact, twice_contact]
  simp_rw [mul_add, mul_sum]
  simp only [mul_left_comm, mul_comm]

theorem spreadBlock_to_padded (d D : ℕ) (A C Δ : ℕ → ℕ → ℤ)
    (fit : InSpread01 d D A C Δ) (h a k b : ℕ) (ok : SpreadBlock D C Δ h a k b) :
    BlockBound D (padZ01 d D A) h a k b := by
  have rad (lo z : ℤ) (q i : ℕ) : 0 ≤ placed g01Nodes.rad 0 lo z q i := by
    unfold placed
    simp only
    split
    · exact le_rfl
    · split
      · simp
      · exact Int.natCast_nonneg _
  unfold BlockBound
  unfold SpreadBlock at ok
  simp only at ok
  apply le_of_mul_le_mul_left _ (by decide : (0 : ℤ) < 2)
  rw [← twice_envelope01]
  refine le_trans ?_ ok
  apply envelope_spread01
  · exact fun i _ ↦ rad _ _ _ i
  · exact fun j _ ↦ rad _ _ _ j
  · exact fun i hi j hj ↦ fit i (mem_range.mp hi) j (mem_range.mp hj)

end EdenPrice

#print axioms EdenPrice.envelope_spread01
#print axioms EdenPrice.twice_envelope01
#print axioms EdenPrice.spreadBlock_to_padded
