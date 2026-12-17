import FitWRate

/-! A finite upper bound for the mean from the rectangle inequality.
Only the upper endpoint for the infinite-volume constant is an input. -/
noncomputable section
namespace EdenV4
open MeasureTheory EdenAxis Real
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem mean_rectangle {L : ℕ} (hL : 0 < L) :
    (∫ w, point (2*L) w ∂law) ≤ 2 * (L:ℝ) * EdenRect.U L := by
  rw [EdenRect.U, mul_div_cancel₀ _ (show (2:ℝ)*L ≠ 0 by positivity)]
  refine integral_mono (point_integrable _) (EdenRect.trip_integrable L) (fun w => ?_)
  rw [point, axis_scale]
  simpa [EdenRect.far,EdenRect.trip] using EdenMirror.le_restricted (EdenRect.reach L) w

theorem price {L : ℕ} (hL : 0 < L) {s : ℝ} (hs : 0 < s) :
    log (1+s) * (∫ w, point (2*L) w ∂law) ≤
      2 * (mu * (s * L) + log (8 * L)) := by
  have a := (div_le_iff₀ (show 0 < s * L by positivity)).mp
    (EdenRect.rectangle_bound hL hs).1
  refine (mul_le_mul_of_nonneg_left (mean_rectangle hL)
    (log_nonneg (by linarith : 1 ≤ 1+s))).trans ?_
  linarith only [a]

theorem shell :
    log (4000000:ℝ) ≤ 15201805 / 1000000 := by
  have h := EdenFitted.Rate.log_lb (x := 759 / 15625) (by norm_num)
  have e : 1 + (759:ℝ) / 15625 = 2^22 / 4000000 := by norm_num
  rw [e,log_div (by norm_num) (by norm_num), log_pow] at h
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at h
  linarith only [h,Real.log_two_lt_d9]

theorem price_log :
    (1212617979:ℝ) / 100000000000 ≤ log (1+122/10000) := by
  refine le_trans ?_ (EdenFitted.Rate.log_lb (x := 122/10000) (by norm_num))
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]

theorem mean_high_of_bound
    (hi : mu ≤ 25000000000000000000 / 60980195994378997037) :
    (∫ w, point 1000000 w ∂law) < 414972194 / 1000 := by
  have h := price (L := 500000) (by decide +kernel) (s := 122/10000) (by norm_num)
  rw [Nat.cast_ofNat,show (8:ℝ)*500000 = 4000000 by norm_num] at h
  have hm : 0 ≤ ∫ w, point 1000000 w ∂law :=
    integral_nonneg (fun w => (line_nonneg _ w).trans (cover _ w))
  have v := (mul_le_mul_of_nonneg_right price_log hm).trans h
  linarith only [v,shell,hi]

theorem mean_low_of_bound (lo : 394763709667 / 1000000000000 < mu) :
    394763709667 / 1000000 < ∫ w, point 1000000 w ∂law := by
  have h := mu_le_mean 1000000
  rw [Nat.cast_ofNat] at h
  linarith only [lo,h]

end EdenV4
#print axioms EdenV4.mean_rectangle
#print axioms EdenV4.price
#print axioms EdenV4.shell
#print axioms EdenV4.price_log
#print axioms EdenV4.mean_high_of_bound
#print axioms EdenV4.mean_low_of_bound
