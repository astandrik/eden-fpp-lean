import FitWRate

/-! Numerical consequences of the Gamma bounds. Both probabilities are
bounded strictly before weakening to the requested closed inequalities. -/
noncomputable section
namespace EdenV4
set_option autoImplicit false
set_option maxHeartbeats 2000000

private theorem log_dyadic {x y : ℝ} {m : ℕ} (hx : 0 ≤ x) (hy : y = (1+x)/2^m) :
    EdenFitted.Rate.odd3 x - m * (0.6931471808 : ℝ) ≤ Real.log y := by
  rw [hy,Real.log_div (by positivity) (by positivity),Real.log_pow]
  exact sub_le_sub (EdenFitted.Rate.log_lb hx)
    (mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le (Nat.cast_nonneg m))

private theorem fast_strict :
    (8000000:ℝ) * Real.exp ((122/10000:ℝ)*390000 -
      Real.log (1+122/10000)*((394763709667:ℝ)/1000000000000*1000000)) < 21/10000000 := by
  have h : (12126179:ℝ)/1000000000 ≤ Real.log (1+122/10000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num))
    norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]
  have target : -(2897:ℝ)/100 ≤ Real.log (21/10000000/8000000) := by
    refine le_trans ?_ (log_dyadic (x:=188583019/1220703125) (m:=42) (by norm_num) (by norm_num))
    norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]
  rw [mul_comm (8000000:ℝ)]
  apply (lt_div_iff₀ (by norm_num : (0:ℝ) < 8000000)).mp
  apply (Real.lt_log_iff_exp_lt (by norm_num)).mp
  exact lt_of_lt_of_le (by linarith only [h]) target

/-- Double the argument before truncating the positive odd series.
The negative coefficient of the logarithm requires a lower bound. -/
private theorem slow_log :
    -(7266338:ℝ)/1000000000 ≤ Real.log (1-724/100000) := by
  rw [show (1:ℝ)-724/100000 = (1+12319/12500)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 8) (fun i _ => by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 12319/12500 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

private theorem slow_strict :
    Real.exp (-(724/100000:ℝ)*418000 -
      Real.log (1-724/100000)*(414972194/1000)) < 169/10000000 := by
  have target : -(1099:ℝ)/100 ≤ Real.log (169/10000000) := by
    refine le_trans ?_ (log_dyadic (x:=8403/78125) (m:=16) (by norm_num) (by norm_num))
    norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]
  apply (Real.lt_log_iff_exp_lt (by norm_num)).mp
  exact lt_of_lt_of_le (by linarith only [slow_log]) target

theorem fast_scalar :
    (8000000:ℝ) * Real.exp ((122/10000:ℝ)*390000 -
      Real.log (1+122/10000)*((394763709667:ℝ)/1000000000000*1000000)) ≤ 21/10000000 :=
  fast_strict.le

theorem slow_scalar :
    Real.exp (-(724/100000:ℝ)*418000 -
      Real.log (1-724/100000)*(414972194/1000)) ≤ 169/10000000 :=
  slow_strict.le

end EdenV4
#check EdenV4.fast_scalar
#check EdenV4.slow_scalar
#print axioms EdenV4.fast_scalar
#print axioms EdenV4.slow_scalar
