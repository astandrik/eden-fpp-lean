import FitWRate
import Result897

/-! The finite rectangle used for the marked lower estimate. -/

noncomputable section
namespace EdenForty
open Real
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem short_log :
    (1 / 27000 : ℝ) - (1 / 27000)^2 / 2 ≤ log (1 + 1/27000) := by
  refine le_trans ?_ (EdenFitted.Rate.log_lb (x := 1/27000) (by norm_num))
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ]

theorem shell_log : log (8 * (100000000000 : ℝ)) ≤ 40 := by
  have h := Real.log_le_log (x := 8 * (100000000000 : ℝ)) (y := 2^40)
    (by norm_num) (by norm_num)
  rw [Real.log_pow] at h
  norm_num at h ⊢
  linarith only [h, Real.log_two_lt_d9]

/-- The rectangle bounds imply the stated strict inequality from an open-wall estimate. -/
theorem from_rectangle
    (h : (200000000000 - 600000 : ℝ) / ((249844/100000) * 200000000000) ≤
      EdenRect.U 100000000000) :
    (40023 : ℝ) / 100000 < EdenAxis.mu := by
  have rectangle := (EdenRect.rectangle_bound (L := 100000000000) (s := 1/27000)
    (by decide +kernel) (by norm_num)).1
  rw [Nat.cast_ofNat] at rectangle
  have hn := EdenRect.at_least_zero 100000000000
  refine lt_of_lt_of_le ?_ rectangle
  have pay := (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left h (by norm_num : (0 : ℝ) ≤ 100000000000))
    (by norm_num : (0 : ℝ) ≤ 1 / 27000 - (1 / 27000)^2 / 2)).trans
    (mul_le_mul_of_nonneg_right short_log (mul_nonneg (by norm_num) hn))
  exact lt_of_lt_of_le (by norm_num)
    (div_le_div_of_nonneg_right (sub_le_sub pay shell_log) (by norm_num))

/-- This theorem displays all remaining assumptions on the height potential. -/
theorem from_wall (F : List ℤ → ℝ)
    (initial : F (List.replicate 200000000001 0) ≤ 600000)
    (finish : ∀ h : List ℤ, ∀ j ∈ h, (j : ℝ) ≤ F h)
    (drift : ∀ h : List ℤ, h ≠ [] →
      4 * EdenWall.drift F h ≤ 4 * (2498388 / 1000000) +
        ((h.length : ℝ) + 1) / 10^15) :
    (40023 : ℝ) / 100000 < EdenAxis.mu := by
  apply from_rectangle
  have cap := EdenWall.scaled_bound (L := 100000000000) (F := F) (B := 600000)
    (v := 2498388 / 1000000) (eps := 1 / 10^15) (by decide +kernel)
    (by positivity) initial (fun h _ _ j hj ↦ finish h j hj)
    (fun h hn _ ↦ by
      have a := drift h (by intro h0; subst h; simp at hn)
      simpa only [div_eq_mul_inv, one_mul] using a)
  rw [Nat.cast_ofNat] at cap
  exact le_trans (by norm_num) cap

theorem goal_of_lower (lo : (40023 : ℝ) / 100000 < EdenAxis.mu) :
    (2 : ℝ)/5 < EdenAxis.mu ∧ EdenAxis.mu < 41/100 :=
  ⟨lt_trans (by norm_num) lo, Eden897.upper.trans_lt (by norm_num)⟩

end EdenForty
#print axioms EdenForty.from_rectangle
#print axioms EdenForty.from_wall
#print axioms EdenForty.goal_of_lower
