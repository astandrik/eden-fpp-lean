import X6Projection
import W6Distribution

/-! Geometry of clipped exterior windows. Weight missing beyond the upper endpoint
is kept in the denominator of the two independent charges. -/
namespace Signed1184
open Finset
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000

theorem M_positive : 0 < M := by decide +kernel

theorem weight_nonneg (d n i : ℕ) : 0 ≤ weight d n i := by
  by_cases hi : i < nx d
  · by_cases hn : n = 0
    · simp only [weight,hi,hn,if_true]
      split <;> first | exact M_positive.le | exact le_rfl
    · rw [weight_expansion d n i hi hn]
      refine sum_nonneg fun k hk ↦ ?_
      split
      · exact atomMass_nonneg n k (mem_range.mp hk)
      · exact le_rfl
  · simp [weight,hi]

theorem weight_sum (d n : ℕ) : ∑ i ∈ range (nx d), weight d n i ≤ M := by
  by_cases hn : n = 0
  · subst n
    simpa using (blankPrice d (fun _ ↦ 1)).le
  have h := window (d := d) hn (fun _ ↦ 1)
  simp only [one_mul, mul_ite, mul_one, mul_zero] at h
  rw [h,← atomMass_sum n]
  apply sum_le_sum
  intro k hk
  split
  · exact le_rfl
  · exact atomMass_nonneg n k (mem_range.mp hk)

theorem near_location {n k : ℕ} (hn : near n) (hk : k < 78) :
    48 ≤ slot n k ∧ slot n k < 138 := by
  obtain ⟨_,h⟩ := hn
  unfold slot location
  omega

theorem near_mass (d : ℕ) {n : ℕ} (hn : near n) :
    ∑ i ∈ range (nx d), weight d n i = M := by
  have h := window (d := d) (n := n) (by have := hn.1; omega) (fun _ ↦ 1)
  simp only [one_mul, mul_ite, mul_one, mul_zero] at h
  rw [h,← atomMass_sum n]
  apply sum_congr rfl
  intro k hk
  have hu := (near_location hn (mem_range.mp hk)).2
  exact if_pos (by unfold nx; omega)

theorem near_support (d : ℕ) {n i : ℕ} (hn : near n) (hi : weight d n i ≠ 0) :
    48 ≤ i ∧ i < 138 := by
  by_contra bad
  apply hi
  by_cases he : i < nx d
  · rw [weight_expansion d n i he (by have := hn.1; omega)]
    refine sum_eq_zero fun k hk ↦ if_neg ?_
    intro eq
    exact bad (eq ▸ near_location hn (mem_range.mp hk))
  · simp [weight,he]

theorem expanded_price {d l r : ℕ} (u v : ℕ) (hl : l ≠ 0) (hr : r ≠ 0) :
    value d (weight d l) (weight 0 r) (c d u v) (t2 d u v l) (t3 d u v r) =
      (∑ i ∈ range 78, atomMass l i *
        if slot l i < nx d then
          (∑ j ∈ range 78, atomMass r j *
            if slot r j < ny then c d u v (slot l i) (slot r j) else 0) +
          M * t3 d u v r (slot l i)
        else 0) +
      M * ∑ j ∈ range 78, atomMass r j *
        if slot r j < ny then t2 d u v l (slot r j) else 0 := by
  unfold value
  have a := window (d := d) hl
    (fun i ↦ (∑ j ∈ range ny, c d u v i j * weight 0 r j) + M*t3 d u v r i)
  have b := window (d := 0) hr (t2 d u v l)
  have r0 (i : ℕ) := window (d := 0) hr (c d u v i)
  rw [show ny = nx 0 by rfl] at *
  simp only [r0] at a ⊢
  conv_lhs =>
    lhs
    arg 2
    ext i
    rw [mul_comm]
  conv_lhs =>
    rhs
    rhs
    arg 2
    ext j
    rw [mul_comm]
  rw [a,b]

end Signed1184
#print axioms Signed1184.M_positive
#print axioms Signed1184.weight_nonneg
#print axioms Signed1184.weight_sum
#print axioms Signed1184.near_location
#print axioms Signed1184.near_mass
#print axioms Signed1184.near_support
#print axioms Signed1184.expanded_price
