import RationalLimit

/- Exact rational enclosures used for the two early tails and vertical exit.
The log series and exponential checks are adapted from the original RationalLimit
and ExpChecks, with names isolated from the earlier scanner's definitions. -/
namespace EdenTails
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

theorem theta_bound : (527632742082371917 : ℝ) / 10^18 < Real.log (100/59) := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 15
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h
  have num : (527632742082371917 : ℝ) / 10^18 / 2 <
      ∑ i ∈ Finset.range 15, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1) := by
    norm_num [Finset.sum_range_succ]
  linarith only [num.trans_le h]


theorem exp_certificate (x r b : ℝ) (hx : 0 ≤ x) (hr : 0 < r)
    (ht : r ≤ ∑ i ∈ Finset.range 16, (x/64)^i / (i.factorial:ℝ))
    (hb : 1 / r^64 ≤ b) : Real.exp (-x) ≤ b := by
  have h : r ≤ Real.exp (x / 64) :=
    ht.trans (Real.sum_le_exp_of_nonneg (by positivity) 16)
  have he : r^64 ≤ Real.exp x := by
    have hp := pow_le_pow_left₀ hr.le h 64
    rw [← Real.exp_nat_mul, show ((64:ℕ):ℝ) * (x / 64) = x by norm_num; ring] at hp
    exact hp
  rw [Real.exp_neg, ← one_div]
  exact (one_div_le_one_div_of_le (by positivity) he).trans hb

theorem expEarly326 : Real.exp (-(10946712771917/10^12)) ≤ 17615827471/10^15 := by
  apply exp_certificate _ (1186541041943583/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem expEarly327 : Real.exp (-(9573863171917/10^12)) ≤ 69522287600/10^15 := by
  apply exp_certificate _ (1161359860509252/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]


theorem side_height : Real.exp (-(33585999077857/10^12)) ≤ 3/10^15 := by
  apply exp_certificate _ (1690089076596984/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]


theorem early_exp326 : Real.exp (13728496/10000000*384326 - 1000000*Real.log (100/59)) ≤
    17615828/10^12 := by
  refine (Real.exp_le_exp.mpr ?_).trans (expEarly326.trans (by norm_num))
  linarith only [theta_bound]

theorem early_exp327 : Real.exp (13728496/10000000*384327 - 1000000*Real.log (100/59)) ≤
    69522288/10^12 := by
  refine (Real.exp_le_exp.mpr ?_).trans (expEarly327.trans (by norm_num))
  linarith only [theta_bound]

theorem height_exp : Real.exp (13728496/10000000*218700 - 569100*Real.log (100/59)) ≤
    3/10^15 := by
  refine (Real.exp_le_exp.mpr ?_).trans side_height
  linarith only [theta_bound]

end EdenTails
#print axioms EdenTails.early_exp326
#print axioms EdenTails.early_exp327
#print axioms EdenTails.height_exp
