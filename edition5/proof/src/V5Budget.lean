import SharpInitial
import Glue01

/-! Use the exact G01 velocity before paying for local errors.
    The logarithm bounds are rational truncations of positive series. -/
noncomputable section
namespace EdenForty.V5Budget
open Real Mixture
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 18000

theorem open_bound {L : ℕ} {B s η : ℝ}
    (hL : 0 < L) (hs : 0 < s) (hη : 0 ≤ η)
    (initial : price g01 (List.replicate (2*L+1) 0) ≤ B)
    (checks : Local g01 join01 edge01 η) :
    (log (1+s) * (L * ((2*(L : ℝ)-B) /
      ((v01 + (2*(L : ℝ)+2)*η/4) * (2*(L : ℝ))))) -
      log (8*L)) / (s*L) ≤ EdenAxis.mu := by
  have h := EdenWall.scaled_bound (L := L) (F := price g01)
    (v := v01) (eps := η) (B := B) hL (by rw [v01_eq]; positivity) initial
    (fun a _ _ j hj ↦ Mixture.finish growth01 a j hj)
    (fun a hlen _ ↦ by
      have hn : a ≠ [] := by
        intro h0
        subst a
        simp at hlen
      exact Mixture.drift growth01 glue01 (accounting01 glue01) checks a hn)
  refine le_trans ?_ (EdenRect.rectangle_bound hL hs).1
  exact div_le_div_of_nonneg_right (sub_le_sub
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h (by positivity))
      (log_nonneg (by linarith only [hs]))) le_rfl) (by positivity)

theorem fee :
    log (8 * (98000000000 : ℝ)) ≤ 27387676 / (10:ℝ)^6 := by
  have low := EdenFitted.Rate.log_lb (x := 38514603 / 95703125) (by norm_num)
  have eq : 1 + (38514603:ℝ) / 95703125 = 2^40 / (8*98000000000) := by norm_num
  rw [eq, log_div (by norm_num) (by norm_num), log_pow] at low
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at low
  norm_num
  linarith only [low, Real.log_two_lt_d9]

theorem discount :
    3736850956134 / (10:ℝ)^17 ≤ log (1 + 1/26760) := by
  refine le_trans ?_ (EdenFitted.Rate.log_lb (x := 1/26760) (by norm_num))
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]

theorem sharp (checks : Local g01 join01 edge01 (1/1000799917193443)) :
    (400234241705 : ℝ)/10^12 < EdenAxis.mu := by
  have h := open_bound (L := 98000000000) (s := 1/26760) (B := 576902)
    (by decide +kernel) (by norm_num) (by norm_num) v5_initial checks
  rw [Nat.cast_ofNat, v01_eq] at h
  refine lt_of_lt_of_le ?_ h
  refine lt_of_lt_of_le ?_ (div_le_div_of_nonneg_right
    (sub_le_sub (mul_le_mul_of_nonneg_right discount ?_) fee) (by norm_num))
  all_goals norm_num

end EdenForty.V5Budget
#check EdenForty.V5Budget.sharp
#print axioms EdenForty.V5Budget.open_bound
#print axioms EdenForty.V5Budget.fee
#print axioms EdenForty.V5Budget.discount
#print axioms EdenForty.V5Budget.sharp
