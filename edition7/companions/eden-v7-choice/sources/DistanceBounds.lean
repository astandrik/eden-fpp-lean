import DistanceMean

/-! Positive lower thresholds and explicit upper thresholds for a fixed distance.
The tilts are deterministic. Both tail estimates refer to the same product law. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Real
open EdenAxis

set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def bend (r : ℝ) : ℝ := r + r^2/2

/-- Use the same radius function for both tails, with different budgets. -/
def radius (v x : ℝ) (n : ℕ) : ℝ := √(2 * (x/n) / v)

def earlyTime (m x : ℝ) (n : ℕ) : ℝ :=
  m * exp (-bend (radius m x n)) * n

def lateTime (v y : ℝ) (n : ℕ) : ℝ :=
  v * (1 + bend (radius v y n)) * n

theorem radius_pos {v x : ℝ} {n : ℕ} (hv : 0 < v) (hx : 0 < x) (hn : 0 < n) :
    0 < radius v x n := by unfold radius; positivity

theorem radius_sq {v x : ℝ} {n : ℕ} (hv : 0 < v) (hx : 0 < x) (hn : 0 < n) :
    (radius v x n)^2/2 * (v*n) = x := by
  unfold radius
  rw [Real.sq_sqrt (by positivity)]
  field_simp

/-- The lower tilt exp(r+r²/2)−1 works without a restriction r<1. -/
theorem bend_lower {r : ℝ} (hr : 0 < r) : 1-r ≤ exp (-bend r) := by
  by_cases h : r < 1
  · have hp := sub_pos.mpr h
    have hc : 0 < r/(2*(1-r)) := by positivity
    have a := log_first hc
    rw [show 1+2*(r/(2*(1-r))) = (1-r)⁻¹ by field_simp; ring, Real.log_inv] at a
    have b : bend r ≤ 2*(r/(2*(1-r)))/(1+r/(2*(1-r))) := by
      rw [le_div_iff₀ (by positivity),bend]
      field_simp
      linarith only [sq_nonneg r]
    exact (Real.log_le_iff_le_exp hp).mp (by linarith only [a,b])
  exact (sub_nonpos.mpr (le_of_not_gt h)).trans (exp_pos _).le

theorem bend_upper {r : ℝ} (hr : 0 < r) : 1 + bend r ≤ exp r := by
  refine le_trans ?_ (Real.sum_le_exp_of_nonneg hr.le 3)
  norm_num [Finset.sum_range_succ,Nat.factorial,bend]
  linarith

theorem early {n : ℕ} (hn : 0 < n) {m x : ℝ} (hm : 0 < m) (lo : m ≤ mu) (hx : 0 < x) :
    law.real {w | line n w < earlyTime m x n} ≤ 8*n * exp (-x) := by
  let r := radius m x n
  have hr : 0 < r := radius_pos hm hx hn
  have he : r^2/2 * (m*n) = x := radius_sq hm hx hn
  have hb : 0 < bend r := by unfold bend; positivity
  have hs : 0 < exp (bend r) - 1 := sub_pos.mpr (Real.one_lt_exp_iff.mpr hb)
  refine (EdenV4.fast hn hs lo _).trans (mul_le_mul_of_nonneg_left
    (exp_le_exp.mpr ?_) (by positivity))
  change (exp (bend r)-1) * (m*exp (-bend r)*n) -
    log (1+(exp (bend r)-1)) * (m*n) ≤ -x
  rw [show 1+(exp (bend r)-1) = exp (bend r) by ring,log_exp]
  have a := mul_le_mul_of_nonneg_right (bend_lower hr) (show 0 ≤ m*n by positivity)
  have b : exp (bend r)*exp (-bend r) = 1 := by rw [← exp_add,add_neg_cancel,exp_zero]
  rw [show (exp (bend r)-1) * (m*exp (-bend r)*n) =
    (exp (bend r)*exp (-bend r) - exp (-bend r)) * (m*n) by ring, b]
  nth_rw 2 [bend]
  linarith only [a,he]

/-- v is an upper bound for the mean divided by n. -/
theorem late {n : ℕ} (hn : 0 < n) {v y : ℝ} (hv : 0 < v)
    (hi : EdenBands.avg n ≤ v*n) (hy : 0 < y) :
    law.real {w | lateTime v y n < point n w} ≤ exp (-y) := by
  let r := radius v y n
  have hr : 0 < r := radius_pos hv hy hn
  have he : r^2/2 * (v*n) = y := radius_sq hv hy hn
  have ht : 0 < 1-exp (-r) := sub_pos.mpr (exp_lt_one_iff.mpr (by linarith))
  have ht' : 1-exp (-r) < 1 := sub_lt_self _ (exp_pos _)
  refine (EdenV4.slow ht ht' hi _).trans (exp_le_exp.mpr ?_)
  change -(1-exp (-r)) * (v*(1+bend r)*n) - log (1-(1-exp (-r))) * (v*n) ≤ -y
  rw [sub_sub_cancel,log_exp]
  have a : exp (-r)*(1+bend r) ≤ 1 := by
    rw [exp_neg,inv_mul_le_iff₀ (exp_pos _),mul_one]
    exact bend_upper hr
  have b := mul_le_mul_of_nonneg_right a (show 0 ≤ v*n by positivity)
  unfold bend at b ⊢
  linarith only [b,he]

theorem one_window {m u x y : ℝ} (hm : 0 < m) (lo : m ≤ mu) (hi : mu ≤ u)
    (hx : 0 < x) (hy : 0 < y) {n : ℕ} (hn : 0 < n) :
    1 - (8*n * exp (-x) + exp (-y)) ≤ IndependentAxis.law.real {w |
      earlyTime m x n ≤ IndependentAxis.line n w ∧
      IndependentAxis.line n w ≤ IndependentAxis.passage n w ∧
      IndependentAxis.passage n w ≤ lateTime (meanRate u n) y n} := by
  have hu := hm.trans_le (lo.trans hi)
  exact EdenBands.window (early hn hm lo hx)
    (late hn (meanRate_pos hu hn) (mean_upper hu hi hn) hy)

end EdenDistance
#print axioms EdenDistance.early
#print axioms EdenDistance.late
#print axioms EdenDistance.one_window
