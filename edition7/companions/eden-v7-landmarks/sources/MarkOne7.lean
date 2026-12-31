import Shared7
import Anytime7

/-! Recover the excess late-tail payment at the first distance. Only positivity
of the supplied upper rate is needed for the threshold comparison. -/
noncomputable section
namespace Scheduled7
open EdenDistance Real IndependentAxis MeasureTheory V7Front
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 18000
local instance : IsProbabilityMeasure law := IndependentAxis.probability

def budget : ℝ := 1/10^5
def z : ℝ := log ((2:ℝ)^24)
def fee : ℝ := 1/2^24
def earlyMark (m : ℝ) (n : ℕ) := earlyTime m (log (8*n) + z) n
def lateMark (u : ℝ) (n : ℕ) := lateTime (meanRate u n) z n

theorem budget_pos : 0 < budget := by norm_num [budget]
theorem budget_le : budget ≤ 1 := by norm_num [budget]
theorem z_pos : 0 < z := log_pos (by norm_num)
theorem fee_eq : exp (-z) = fee := by
  rw [z,exp_neg,exp_log (by norm_num : (0:ℝ)<2^24),fee,one_div]

theorem z_le : z ≤ 24*(6931471808/10^10) := by
  rw [z,log_pow]
  norm_num
  linarith only [Real.log_two_lt_d9]

theorem late_rebate : lateTime 1 z 1 ≤ (469:ℝ)/20 := by
  rw [V7Formula.shapeB (by decide) (by norm_num) z_pos]
  have a : √(2*(1*↑(1:ℕ))*z) ≤ (29:ℝ)/5 := by
    apply Real.sqrt_le_iff.mpr
    constructor
    · norm_num
    · norm_num
      linarith only [z_le]
  norm_num at a ⊢
  linarith only [a,z_le]

theorem initial_charge {u : ℝ} (positive : 0 < u) :
    (469:ℝ)/20 ≤ EdenDistance.upper u budget 1 := by
  have lo : 2 ≤ log (8:ℝ) := by
    rw [show (8:ℝ) = 2^3 by norm_num,log_pow]
    norm_num
    linarith only [Real.log_two_gt_d9]
  have hy : 12 ≤ pointLog budget 1 := by
    have l := Real.log_le_log (show (0:ℝ)<2^18 by norm_num)
      (show (2:ℝ)^18 ≤ 2*(1:ℕ)*((1:ℕ)+1:ℝ)/budget by norm_num [budget])
    rw [Real.log_pow] at l
    unfold pointLog
    norm_num at l ⊢
    linarith only [l,Real.log_two_gt_d9]
  have hM : 3 ≤ V7Formula.M u 1 := by
    unfold V7Formula.M
    norm_num
    have t : 0 ≤ √u * √(log 8) := mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
    have su := Real.sq_sqrt positive.le
    have sl := Real.sq_sqrt (show 0 ≤ log (8:ℝ) by linarith)
    nlinarith only [su,sl,t,lo,positive]
  have h : (169:ℝ)/20 ≤ √(2*V7Formula.M u 1*pointLog budget 1) := by
    have k : (2:ℝ)*3*12 ≤ 2*V7Formula.M u 1*pointLog budget 1 := by gcongr
    apply (Real.le_sqrt (by norm_num) (le_trans (by norm_num) k)).mpr
    exact le_trans (by norm_num) k
  rw [EdenDistance.upper,V7Formula.shapeB (by decide) (meanRate_pos positive (by decide))
    (pointLog_pos (by decide) budget_pos budget_le),V7Formula.shapeM (by decide) positive]
  linarith only [h,hM,hy]

theorem exp_early {n : ℕ} (hn : 0<n) (y : ℝ) :
    8*n * exp (-(log (8*n)+y)) = exp (-y) := by
  rw [neg_add,exp_add,exp_neg,exp_log (by positivity),← mul_assoc,
      mul_inv_cancel₀ (by positivity),one_mul]

theorem first {m u : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u) :
    1-(budget/4+fee) ≤ law.real {w |
      lower m budget 1 ≤ line 1 w ∧ line 1 w ≤ passage 1 w ∧
      passage 1 w ≤ EdenDistance.upper u budget 1} := by
  have a := early (by decide : 0 < (1:ℕ)) hp lo (lineLog_pos (by decide : 0 < (1:ℕ)) budget_pos budget_le)
  have b := late (by decide : 0 < (1:ℕ)) zero_lt_one
    (by simpa only [one_mul] using straight_mean 1) z_pos
  have h := EdenBands.window a b
  have e : exp (-pointLog budget 1) = budget/4 := by
    rw [pointLog,exp_neg,exp_log (by norm_num [budget] : 0 < (2:ℝ)*(1:ℕ)*((1:ℕ)+1:ℝ)/budget)]
    norm_num [budget]
  rw [lineLog,exp_early (by decide : 0 < (1:ℕ)),e,fee_eq] at h
  refine h.trans (measureReal_mono ?_)
  rintro w ⟨l,p,r⟩
  exact ⟨l,p,r.trans (late_rebate.trans (initial_charge (hp.trans_le (lo.trans hi))))⟩

def one (m u : ℝ) (n : ℕ) : Set IndependentAxis.Field :=
  {w | earlyMark m n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ lateMark u n}

theorem one_probability {m u : ℝ} (hp : 0<m) (lo : m ≤ EdenAxis.mu)
    (hi : EdenAxis.mu ≤ u) {n : ℕ} (hn : 0<n) :
    1-(fee+fee) ≤ law.real (one m u n) := by
  have h := one_window hp lo hi (add_pos (shell_log_pos hn) z_pos) z_pos hn
  rw [exp_early hn,fee_eq] at h
  exact h

#print axioms initial_charge
#print axioms first
#print axioms one_probability
end Scheduled7
