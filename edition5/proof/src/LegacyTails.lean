import TailScalars

/-! The four finite-distance events from v3 at once. The upper tilt is
unchanged. The earlier thresholds leave more than 54 decimal places. -/
noncomputable section
namespace EdenV4
open Real
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option exponentiation.threshold 512

theorem older_fast :
    (8000000:ℝ) * exp ((27/1000:ℝ)*384327 -
      log (1+27/1000)*((394763709667:ℝ)/1000000000000*1000000)) ≤ 9/10^55 := by
  have h := EdenFitted.Rate.log_lb (x := 27/1000) (by norm_num)
  have h' := EdenFitted.Rate.log_lb (x := 2/5) (by norm_num)
  have a : log ((1 + (2:ℝ)/5)/2^203) ≤ log (9/10^55/8000000) :=
    log_le_log (by norm_num) (by norm_num)
  rw [log_div (by norm_num) (by norm_num), log_pow] at a
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at h h'
  rw [mul_comm (8000000:ℝ)]
  apply (le_div_iff₀ (by norm_num : (0:ℝ) < 8000000)).mp
  apply (le_log_iff_exp_le (by norm_num)).mp
  linarith only [h,h',a,log_two_lt_d9]

theorem older_slow :
    exp (-(724/100000:ℝ)*435712 -
      log (1-724/100000)*(414972194/1000)) ≤ 1/10^55 := by
  have hc : exp (-(724/100000:ℝ)*(435712 - 418000)) ≤ 1/10^55 := by
    apply (le_log_iff_exp_le (by norm_num)).mp
    have a : log (1 / (2:ℝ)^183) ≤ log (1/10^55) :=
      log_le_log (by norm_num) (by norm_num)
    rw [log_div one_ne_zero (by norm_num),log_one,log_pow] at a
    linarith only [a,log_two_lt_d9]
  rw [show -(724/100000:ℝ)*435712 - log (1-724/100000)*(414972194/1000) =
      (-(724/100000:ℝ)*418000 - log (1-724/100000)*(414972194/1000)) +
        -(724/100000:ℝ)*(435712 - 418000) by ring,exp_add]
  exact (mul_le_of_le_one_left (exp_pos _).le
    (slow_scalar.trans (by norm_num))).trans hc

end EdenV4
#print axioms EdenV4.older_fast
#print axioms EdenV4.older_slow
