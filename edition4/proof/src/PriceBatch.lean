import PriceEnvelope
import FitWDecode

/-! Sufficient signed row bounds for simultaneous comparison of 256-bit series. -/

namespace EdenPrice
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 1800000

variable {ι κ : Type}

/-- The one-sided row condition does not require the sign of the row product. -/
theorem lever (x m r z q : ℤ) (hx : |x-m| ≤ r)
    (hq : r ≠ 0 → z ≤ q ∧ 0 ≤ q) :
    x * z ≤ (m-r)*z + 2*r*q := by
  by_cases h : r = 0
  · have u := abs_le.mp hx
    have v : x = m := by omega
    rw [v,h]
    ring_nf
    exact le_rfl
  · obtain ⟨he,hn⟩ := hq h
    have u := abs_le.mp hx
    have hy : (x-(m-r))*z ≤ 2*r*q :=
      mul_le_mul_of_nonneg_left he (by omega) |>.trans
        (mul_le_mul_of_nonneg_right (by omega) hn)
    calc
      _ = (m-r)*z + (x-(m-r))*z := by ring
      _ ≤ _ := add_le_add le_rfl hy

/-- The row price is linear in the right centers and radii. -/
def cost (m r q z e : ℤ) : ℤ := (m-r)*z + 2*r*q + (|m|+r)*e

/-- Rowwise sufficient bound on a finite bilinear contact. -/
theorem row_upper (J : Finset κ) (a n s y : κ → ℤ) (x m r q : ℤ)
    (hx : |x-m| ≤ r) (hy : ∀ j ∈ J, |y j - n j| ≤ s j)
    (hq : r ≠ 0 → (∑ j ∈ J, a j * n j) ≤ q ∧ 0 ≤ q) :
    (∑ j ∈ J, x * a j * y j) ≤
      cost m r q (∑ j ∈ J, a j * n j) (∑ j ∈ J, |a j| * s j) := by
  have hu : |x| ≤ |m|+r := by
    calc
      _ = |m+(x-m)| := by rw [add_sub_cancel]
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add le_rfl hx)
  unfold cost
  calc
    _ = x * (∑ j ∈ J, a j * n j) + ∑ j ∈ J, x * (a j * (y j - n j)) := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ ↦ ?_
      ring
    _ ≤ _ := by
      refine add_le_add (lever x m r _ q hx hq) ?_
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun j hj ↦ (le_abs_self _).trans ?_
      rw [abs_mul,abs_mul]
      exact mul_le_mul hu (mul_le_mul_of_nonneg_left (hy j hj) (abs_nonneg _))
        (mul_nonneg (abs_nonneg _) (abs_nonneg _)) ((abs_nonneg _).trans hu)

/-- Decode all signed differences from one comparison with a scalar bound. -/
theorem packed_le (n : ℕ) (u : ℤ) (f : ℕ → ℤ)
    (mag : ∀ t < n, |u-f t| < (2:ℤ)^255)
    (ok : FittedInt.good n (u*FittedInt.repeated n - series n f) = true) :
    ∀ t < n, f t ≤ u := by
  have eq : u*FittedInt.repeated n - series n f = series n (fun t ↦ u-f t) := by
    rw [repeated_series]
    unfold series
    simp_rw [Finset.mul_sum, ← Finset.sum_sub_distrib,one_mul,sub_mul]
  rw [eq] at ok
  intro t ht
  exact sub_nonneg.mp (series_nonneg _ mag ok t ht)

/-- An integer linear form applied to all lanes at once. -/
theorem series_sum (n : ℕ) (J : Finset κ) (f : κ → ℕ → ℤ) :
    series n (fun t ↦ ∑ j ∈ J, f j t) = ∑ j ∈ J, series n (f j) := by
  unfold series
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]

theorem series_linear (n : ℕ) (J : Finset κ) (c : κ → ℤ) (f : ℕ → κ → ℤ) :
    series n (fun t ↦ ∑ j ∈ J, c j*f t j) =
      ∑ j ∈ J, c j*series n (fun t ↦ f t j) := by
  unfold series
  simp_rw [Finset.sum_mul,mul_assoc,Finset.mul_sum]
  rw [Finset.sum_comm]

theorem series_cost (n : ℕ) (m r q : ℤ) (z e : ℕ → ℤ) :
    series n (fun t ↦ cost m r q (z t) (e t)) =
    (m-r)*series n z + 2*r*q*FittedInt.repeated n + (|m|+r)*series n e := by
  rw [repeated_series]
  unfold series cost
  simp_rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  ring

end EdenPrice

#print axioms EdenPrice.row_upper
#print axioms EdenPrice.packed_le
#print axioms EdenPrice.series_linear
#print axioms EdenPrice.series_cost
