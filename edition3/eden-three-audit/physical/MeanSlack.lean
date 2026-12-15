import EdenScalar

/-! Explicit slack in the mean bound at the original tilt and strip parameters. -/
open EdenCalc Real
noncomputable section
namespace EdenSlack
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

theorem log_lower : 5415310701269/10^15 < log (1+z) := by
  have h := Real.sum_range_le_log_div (x := 543/200543) (by norm_num) (by norm_num) 3
  rw [show (1+(543:ℝ)/200543)/(1-543/200543) = 1+z by norm_num [z]] at h
  norm_num [Finset.sum_range_succ] at h
  linarith only [h]

theorem exp_upper :
    exp (-(7378222977/10^9 : ℝ)) ≤ (9998/10000)^2 / (1 + (H:ℝ)*(z*b)) := by
  apply shortExp _ (1122192918527/10^12) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial, H, z, b]

theorem price :
    exp (-log (1+z) * (43750757932/10^5)) ≤
      exp (-z*D) * ((9998/10000 * exp (-z*a))^2 / (1 + (H:ℝ)*(z*b))) := by
  have h : -log (1+z) * (43750757932/10^5) - (-z*D+2*(-z*a)) ≤ -(7378222977/10^9) := by
    have low := log_lower
    norm_num [z, D, a] at low ⊢
    linarith only [low]
  have e := (exp_le_exp.mpr h).trans exp_upper
  rw [Real.exp_sub] at e
  refine ((div_le_iff₀ (exp_pos _)).mp e).trans_eq ?_
  rw [Real.exp_add, two_mul, Real.exp_add]
  ring

end EdenSlack
end

#print axioms EdenSlack.log_lower
#print axioms EdenSlack.exp_upper
#print axioms EdenSlack.price
