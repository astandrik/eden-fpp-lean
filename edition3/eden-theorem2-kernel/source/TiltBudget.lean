import RationalLimit

/-! Exact positive-moment budgets with four simple east moves.
A degree-three lower Taylor polynomial is sufficient for both factors. -/
namespace EdenMoment
open Real
set_option maxHeartbeats 1500000

theorem unit_bound : (31441037 / 31250000 : ℝ) ≤ exp (6094575/10^9) := by
  refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num) 4)
  norm_num [Finset.sum_range_succ, Nat.factorial]

theorem setup_bound :
    ((1+(14/1000:ℝ)*(1390000000/1000000000))/(1+(14/1000)*(430000000/1000000000))) /
       (1-14/1000)^4 ≤ exp (7/100) := by
  refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num) 4)
  norm_num [Finset.sum_range_succ, Nat.factorial]

theorem exp_budget {u : ℝ} (hu : u ≤ 1 + (14/1000)*(1390000000/1000000000)) (k : ℕ) :
    (((31441037 / 31250000 : ℝ)^k / (1 + (14/1000)*(430000000/1000000000))) * u) /
       (1-14/1000)^4 ≤ exp (k*(6094575/10^9)+7/100) := by
  have setup : (u / (1+(14/1000)*(430000000/1000000000))) /
      (1-14/1000)^4 ≤ exp (7/100) :=
    (div_le_div_of_nonneg_right (div_le_div_of_nonneg_right hu (by norm_num)) (by norm_num)).trans
      setup_bound
  rw [Real.exp_add,Real.exp_nat_mul]
  have first := mul_le_mul_of_nonneg_left setup
    (show 0 ≤ (31441037 / 31250000 : ℝ)^k by positivity)
  have last := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) unit_bound k)
    (Real.exp_pos (7/100)).le
  exact le_trans (le_of_eq (by ring)) (first.trans last)

theorem side_budget {u : ℝ} (hu : u ≤ 1 + (14/1000)*(1390000000/1000000000)) (k : ℕ)
    (hk : k ≤ 499994) :
    (((31441037 / 31250000 : ℝ)^k / (1 + (14/1000)*(430000000/1000000000))) * u) /
       (1-14/1000)^4 ≤ exp (3047325493850366 / 10^12) := by
  refine (exp_budget hu k).trans (exp_le_exp.mpr ?_)
  have a : (k : ℝ) ≤ 499994 := by exact_mod_cast hk
  linarith only [a]

theorem line_budget {u : ℝ} (hu : u ≤ 1 + (14/1000)*(1390000000/1000000000)) (k : ℕ)
    (hk : k ≤ 999996) :
    (((31441037 / 31250000 : ℝ)^k / (1 + (14/1000)*(430000000/1000000000))) * u) /
       (1-14/1000)^4 ≤ exp (6094658059602953 / 10^12) := by
  refine (exp_budget hu k).trans (exp_le_exp.mpr ?_)
  have a : (k : ℝ) ≤ 999996 := by exact_mod_cast hk
  linarith only [a]

end EdenMoment
#print axioms EdenMoment.side_budget
#print axioms EdenMoment.line_budget
