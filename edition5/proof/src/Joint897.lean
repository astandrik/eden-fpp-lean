import Mean897
import JointTails

/-! A common field for the two finite intervals. The sharp estimate keeps
the early bound and improves the late bound using the new point mean. -/
open MeasureTheory EdenAxis
noncomputable section
namespace Eden897
set_option autoImplicit false
set_option maxHeartbeats 2200000

private theorem slow_log :
    -(72663364:ℝ)/10000000000 ≤ Real.log (1-724/100000) := by
  rw [show (1:ℝ)-724/100000 = (1+12319/12500)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ => by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 12319/12500 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem slow_scalar :
    Real.exp (-(724/100000:ℝ)*418000 -
      Real.log (1-724/100000)*(414962108/1000)) < 1564/100000000 := by
  have target : -(110657:ℝ)/10000 ≤ Real.log (1564/100000000) := by
    have a := EdenFitted.Rate.log_lb (x:=9759/390625) (by norm_num)
    rw [show (1564:ℝ)/100000000 = (1+9759/390625)/2^16 by norm_num,
      Real.log_div (by norm_num) (by norm_num),Real.log_pow]
    refine le_trans ?_ (sub_le_sub a (mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le
      (by positivity)))
    norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ]
  apply (Real.lt_log_iff_exp_lt (by norm_num)).mp
  exact lt_of_lt_of_le (by linarith only [slow_log]) target

theorem slow_one
    (hi : EdenAxis.mu ≤ 10000000000000000000000000000 / 24395186016480318590202839368) :
    law.real {w | 418000 < point 1000000 w} ≤ 1564/100000000 :=
  (EdenV4.slow (t:=724/100000) (by norm_num) (by norm_num) (mean_high hi).le 418000).trans
    slow_scalar.le

theorem sharp (lo : 394763709667 / 1000000000000 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ 10000000000000000000000000000 / 24395186016480318590202839368) :
    99998226/100000000 ≤ IndependentAxis.law.real {w |
      390000 ≤ IndependentAxis.line 1000000 w ∧
      IndependentAxis.line 1000000 w ≤ IndependentAxis.passage 1000000 w ∧
      IndependentAxis.passage 1000000 w ≤ 418000} :=
  le_trans (by norm_num) (EdenV4.window (EdenV4.fast_one lo) (slow_one hi))

theorem wide (lo : 394763709667 / 1000000000000 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ 10000000000000000000000000000 / 24395186016480318590202839368) :
    1-1/10^54 ≤ IndependentAxis.law.real {w |
      384327 ≤ IndependentAxis.line 1000000 w ∧
      IndependentAxis.line 1000000 w ≤ IndependentAxis.passage 1000000 w ∧
      IndependentAxis.passage 1000000 w ≤ 435712} :=
  EdenV4.wide lo (hi.trans (by norm_num))

end Eden897
#check Eden897.sharp
#check Eden897.wide
#print axioms Eden897.slow_scalar
#print axioms Eden897.slow_one
#print axioms Eden897.sharp
#print axioms Eden897.wide
