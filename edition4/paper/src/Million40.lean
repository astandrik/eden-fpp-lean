import Result897

/-! Stability of two improved finite windows under just the new lower
endpoint. The mean upper endpoint and the point tail for 418000 are
taken from the unchanged upper certificate. -/
open MeasureTheory EdenAxis
noncomputable section
namespace EdenForty.Million
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

private theorem dyadic (m : ℕ) (u : ℝ) (hu : u < -(m:ℝ)*0.6931471808) :
    Real.exp u ≤ 1/2^m := by
  apply le_of_lt
  apply (Real.lt_log_iff_exp_lt (by positivity)).mp
  rw [Real.log_div (by norm_num) (by positivity),Real.log_one,Real.log_pow]
  have h := mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le (Nat.cast_nonneg (α := ℝ) m)
  linarith only [h,hu]

theorem early395 (lo : 400150651079/10^12 < mu) :
    law.real {w | line 1000000 w < 395000} ≤ 8000000 * (1/2^48) := by
  have f := EdenV4.fast (n := 1000000) (by decide +kernel)
    (s := 1304/100000) (by norm_num) lo.le 395000
  rw [Nat.cast_ofNat,show (8:ℝ)*1000000 = 8000000 by norm_num] at f
  refine f.trans (mul_le_mul_of_nonneg_left (dyadic 48 _ ?_) (by norm_num))
  have h : 129557/10000000 ≤ Real.log (1+(1304:ℝ)/100000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num))
    norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]
  norm_num at h ⊢
  linarith only [h]

theorem early389 (lo : 400150651079/10^12 < mu) :
    law.real {w | line 1000000 w < 389600} ≤ 8000000 * (1/2^204) := by
  have f := EdenV4.fast (n := 1000000) (by decide +kernel)
    (s := 2708/100000) (by norm_num) lo.le 389600
  rw [Nat.cast_ofNat,show (8:ℝ)*1000000 = 8000000 by norm_num] at f
  refine f.trans (mul_le_mul_of_nonneg_left (dyadic 204 _ ?_) (by norm_num))
  have h : 267198/10000000 ≤ Real.log (1+(2708:ℝ)/100000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num))
    norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]
  norm_num at h ⊢
  linarith only [h]

theorem late425 : law.real {w | 425250 < point 1000000 w} ≤ 1/2^180 := by
  have s := EdenV4.slow (t := 2419/100000) (by norm_num) (by norm_num)
    (Eden897.mean_high Eden897.upper).le 425250
  refine s.trans (dyadic 180 _ ?_)
  have low : -(24488:ℝ)/1000000 ≤ Real.log (1-2419/100000) := by
    rw [show (1:ℝ)-2419/100000 = (1+47581/50000)/2 by norm_num,
        Real.log_div (by norm_num) (by norm_num)]
    have h := sum_le_hasSum (Finset.range 8) (fun i _ => by positivity)
      (Real.hasSum_log_one_add (show (0:ℝ) ≤ 47581/50000 by norm_num))
    refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
    norm_num [Finset.sum_range_succ]
  norm_num at low ⊢
  linarith only [low]

theorem mean (lo : 400150651079/10^12 < mu) :
    400150651079/1000000 < (∫ w, IndependentAxis.passage 1000000 w ∂IndependentAxis.law) ∧
    (∫ w, IndependentAxis.passage 1000000 w ∂IndependentAxis.law) < 414962108/1000 := by
  rw [IndependentAxis.raw_mean]
  refine ⟨?_, Eden897.mean_high Eden897.upper⟩
  have h := mu_le_mean 1000000
  rw [Nat.cast_ofNat] at h
  linarith only [lo,h]

theorem narrow (lo : 400150651079/10^12 < mu) :
    99998433/100000000 ≤ IndependentAxis.law.real {w |
      395000 ≤ IndependentAxis.line 1000000 w ∧
      IndependentAxis.line 1000000 w ≤ IndependentAxis.passage 1000000 w ∧
      IndependentAxis.passage 1000000 w ≤ 418000} :=
  le_trans (by norm_num) (EdenV4.window (early395 lo) (Eden897.slow_one Eden897.upper))

theorem wide (lo : 400150651079/10^12 < mu) :
    1-1/10^54 ≤ IndependentAxis.law.real {w |
      389600 ≤ IndependentAxis.line 1000000 w ∧
      IndependentAxis.line 1000000 w ≤ IndependentAxis.passage 1000000 w ∧
      IndependentAxis.passage 1000000 w ≤ 425250} :=
  le_trans (by norm_num) (EdenV4.window (early389 lo) late425)

end EdenForty.Million
#check EdenForty.Million.mean
#check EdenForty.Million.narrow
#check EdenForty.Million.wide
#print axioms EdenForty.Million.early395
#print axioms EdenForty.Million.early389
#print axioms EdenForty.Million.late425
#print axioms EdenForty.Million.mean
#print axioms EdenForty.Million.narrow
#print axioms EdenForty.Million.wide
