import EdenScalar

/-! Exact substitution into the static inequalities. We compare exponentials
after subtracting their common exponents, so the kernel only needs small
rational lower sums for exp. -/
namespace EdenCalc
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

private theorem scale {x y c : ℝ} (le : Real.exp (x-y) ≤ c) :
    Real.exp x ≤ c * Real.exp y := by
  rw [Real.exp_sub] at le
  exact (div_le_iff₀ (Real.exp_pos _)).mp le

private theorem vertical {u v : ℝ}
    (margin : u + (13728496/10000000*cutoff - (H:ℝ)*Real.log (100/59)) - v ≤ -(2077/100)) :
    Real.exp u * δ ≤ (2/1000000000) * Real.exp v := by
  unfold δ
  rw [mul_left_comm,← Real.exp_add]
  have e := scale ((Real.exp_le_exp.mpr margin).trans certtiny)
  linarith only [e]

theorem tilt : Real.exp Q + Real.exp (η * cutoff) * δ ≤ Real.exp Q' := by
  have x : Q - Q' ≤ -(1/2000) := by norm_num [Q,Q']
  have le := scale ((Real.exp_le_exp.mpr x).trans certtiltCost)
  have tail : Real.exp (η * cutoff) * δ ≤ (2/1000000000)*Real.exp Q' := by
    apply vertical
    norm_num [η,cutoff,H,Q']
    linarith only [EdenTails.theta_bound]
  linarith only [tail,le,Real.exp_pos Q']

theorem mass : 9998/10000 * Real.exp (-z*a) ≤ Real.exp (-z*a) - Real.exp (-z*cutoff) - δ := by
  have x : -z*cutoff - (-z*a) ≤ -9 := by norm_num [z,cutoff,a]
  have le := scale ((Real.exp_le_exp.mpr x).trans certmassDelay)
  have tail : Real.exp 0 * δ ≤ (2/1000000000)*Real.exp (-z*a) := by
    apply vertical
    norm_num [z,cutoff,H,a]
    linarith only [EdenTails.theta_bound]
  rw [Real.exp_zero,one_mul] at tail
  linarith only [tail,le,Real.exp_pos (-z*a)]

theorem mean : Real.exp (-Real.log (1+z) * (437508362247/10^6)) ≤
      Real.exp (-z*D) * ((9998/10000 * Real.exp (-z*a))^2 / (1 + (H:ℝ)*(z*b))) := by
  have x : -Real.log (1+z) * (437508362247/10^6) - (-z*D+2*(-z*a)) ≤ -(369/50) := by
    have low := logz
    norm_num [z,D,a] at low ⊢
    linarith only [low]
  have small : (39:ℝ)/62500 ≤ (9998/10000)^2 / (1 + (H:ℝ)*(z*b)) := by
    norm_num [H,z,b]
  refine (scale ((Real.exp_le_exp.mpr x).trans (certmeanCost.trans small))).trans_eq ?_
  rw [Real.exp_add,two_mul,Real.exp_add]
  ring

theorem kernel : Real.exp (t*D) * (1 + (H:ℝ)*(t*b)) ≤ Real.exp (t*D + 7691/1000) := by
  have e := certkernelControl
  rw [Real.exp_neg, one_div, inv_le_inv₀ (Real.exp_pos _) (by norm_num)] at e
  rw [Real.exp_add]
  exact mul_le_mul_of_nonneg_left ((by norm_num [H,t,b,s] :
    1 + (H:ℝ)*(t*b) ≤ 2188).trans e) (Real.exp_pos _).le

theorem probability_delay : Real.exp (Q'-η*cutoff) ≤ 1/1000000000 := by
  refine (Real.exp_le_exp.mpr ?_).trans certtiny
  norm_num [Q',η,cutoff]

theorem point102 : Real.exp (β*(t*D+7691/1000) + (1-β)*(2*Q') - h*439102) +
      2 * Real.exp (Q'-η*cutoff) ≤ 4959512103/10^12 := by
  refine (add_le_add ((Real.exp_le_exp.mpr ?_).trans certP102)
    (mul_le_mul_of_nonneg_left probability_delay (by norm_num : (0:ℝ) ≤ 2))).trans ?_
  all_goals norm_num [β,t,s,η,D,Q',h]

theorem point165 : Real.exp (β*(t*D+7691/1000) + (1-β)*(2*Q') - h*439165) +
      2 * Real.exp (Q'-η*cutoff) ≤ 3660463391/10^12 := by
  refine (add_le_add ((Real.exp_le_exp.mpr ?_).trans certP165)
    (mul_le_mul_of_nonneg_left probability_delay (by norm_num : (0:ℝ) ≤ 2))).trans ?_
  all_goals norm_num [β,t,s,η,D,Q',h]

theorem point_old : Real.exp (β*(t*D+7691/1000) + (1-β)*(2*Q') - h*440165) +
      2 * Real.exp (Q'-η*cutoff) ≤ 30492937/10^12 := by
  refine (add_le_add ((Real.exp_le_exp.mpr ?_).trans certPold)
    (mul_le_mul_of_nonneg_left probability_delay (by norm_num : (0:ℝ) ≤ 2))).trans ?_
  all_goals norm_num [β,t,s,η,D,Q',h]

theorem line712 : Real.exp (6094658059602953/10^12 - η*435712) ≤ 4942221280/10^12 := by
  refine (Real.exp_le_exp.mpr ?_).trans (certL712.trans ?_)
  all_goals norm_num [η]

theorem line810 : Real.exp (6094658059602953/10^12 - η*435810) ≤ 1253343628/10^12 := by
  refine (Real.exp_le_exp.mpr ?_).trans (certL810.trans ?_)
  all_goals norm_num [η]

theorem line_old : Real.exp (6094658059602953/10^12 - η*436800) ≤ 1199/10^12 := by
  refine (Real.exp_le_exp.mpr ?_).trans (certLold.trans ?_)
  all_goals norm_num [η]

end EdenCalc

#check EdenCalc.tilt
#print axioms EdenCalc.tilt
#check EdenCalc.mass
#print axioms EdenCalc.mass
#check EdenCalc.mean
#print axioms EdenCalc.mean
#check EdenCalc.kernel
#print axioms EdenCalc.kernel
#check EdenCalc.point102
#print axioms EdenCalc.point102
#check EdenCalc.point165
#print axioms EdenCalc.point165
#check EdenCalc.point_old
#print axioms EdenCalc.point_old
#check EdenCalc.line712
#print axioms EdenCalc.line712
#check EdenCalc.line810
#print axioms EdenCalc.line810
#check EdenCalc.line_old
#print axioms EdenCalc.line_old
