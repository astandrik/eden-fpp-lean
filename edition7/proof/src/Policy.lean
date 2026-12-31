import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SimpRw
namespace EdenPolicy
theorem rounding_step (d a W C : Int)
    (ha : 1 ≤ a) (hd : d ≤ 108)
    (rounding : C ≤ d * W ∧ d * W < C + d) :
    d * (W - 107) ≤ C - (d - a) * 107 ∧ C ≤ d * W := by
  rw [Int.mul_sub, Int.sub_mul]
  omega

theorem counterexample :
    (1000000081:ℤ) ≤ 108*9259261 ∧ 108*9259261 < 1000000081+108 ∧
    1000000081-(108-1)*106 < 108*(9259261-106) := by norm_num

/-- B includes the scale and the sum of old prices over forward arrows.
The function H is the exact step value. The order is over internal
successors only, including extra-site fills. -/
theorem policy_sandwich {σ : Type} [Fintype σ]
    (rank : σ → ℕ) (d a W B H : σ → ℝ) (r : σ → σ → ℝ) (K : ℝ)
    (pos : ∀ i, 0 < d i)
    (nonneg : ∀ i j, 0 ≤ r i j)
    (earlier : ∀ i j, 0 < r i j → rank j < rank i)
    (mass : ∀ i, ∑ j, r i j = d i - a i)
    (equation : ∀ i, d i * H i = B i + ∑ j, r i j * H j)
    (rounding : ∀ i, B i + ∑ j, r i j * W j ≤ d i * W i)
    (error : ∀ i, d i * W i ≤ B i + (∑ j, r i j * W j) + a i*K) :
    ∀ i, W i - K ≤ H i ∧ H i ≤ W i := by
  intro i
  induction i using (measure rank).wf.induction with
  | h i ih =>
    have inner (j : σ) : r i j * (W j - K) ≤ r i j * H j ∧
        r i j * H j ≤ r i j * W j := by
      rcases (nonneg i j).eq_or_lt with h|h
      · simp [← h]
      have prev := ih j (earlier i j h)
      exact ⟨mul_le_mul_of_nonneg_left prev.1 h.le, mul_le_mul_of_nonneg_left prev.2 h.le⟩
    have low := Finset.sum_le_sum (s:=Finset.univ) (fun j _ => (inner j).1)
    have hi := Finset.sum_le_sum (s:=Finset.univ) (fun j _ => (inner j).2)
    simp_rw [mul_sub] at low
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, mass i] at low
    constructor
    · apply le_of_mul_le_mul_left _ (pos i)
      linarith only [low, equation i, error i]
    · apply le_of_mul_le_mul_left _ (pos i)
      linarith only [hi, equation i, rounding i]

/-- Expected cumulative scaled cost and expected boundary bias. -/
theorem telescope (F h : ℕ → ℝ) (lo hi : ℝ)
    (zero : F 0 = 0)
    (step : ∀ j, lo + h j ≤ F (j+1) - F j + h (j+1) ∧
       F (j+1) - F j + h (j+1) ≤ hi + h j) (n : ℕ) :
    n*lo + h 0 - h n ≤ F n ∧ F n ≤ n*hi + h 0 - h n := by
  induction n with
  | zero => simp [zero]
  | succ n ih =>
    push_cast
    constructor <;> linarith [(step n).1, (step n).2, ih.1, ih.2]

/-- Application of the uniform correction at a single step. -/
theorem effective_budget :
    ((34:ℤ)*1022841228 - 34776601719 = 33) ∧
    (34:ℤ) * (1022841228-32) > 34776601719 - (34-1)*32 ∧
    434953262 - (33:ℤ) = 434953229 := by norm_num

open Filter Topology
/-- Uniform finite-horizon bounds do not assume convergence. -/
theorem average_squeeze (F h : ℕ → ℝ) (lo hi C : ℝ)
    (zero : F 0 = 0)
    (step : ∀ j, lo + h j ≤ F (j+1) - F j + h (j+1) ∧
       F (j+1) - F j + h (j+1) ≤ hi + h j)
    (bd : ∀ n, |h 0-h n| ≤ C) (n : ℕ) (hn : 0 < n) :
    lo-C/n ≤ F n/n ∧ F n/n ≤ hi+C/n := by
  obtain ⟨hl,hu⟩ := telescope F h lo hi zero step n
  have hh : (0:ℝ)<n := by exact_mod_cast hn
  obtain ⟨h1,h2⟩ := abs_le.mp (bd n)
  constructor
  · rw [le_div_iff₀ hh, sub_mul, div_mul_cancel₀ _ hh.ne']
    linarith
  · rw [div_le_iff₀ hh, add_mul, div_mul_cancel₀ _ hh.ne']
    linarith

theorem limit_between (F h : ℕ → ℝ) (lo hi C L : ℝ)
    (zero : F 0 = 0)
    (step : ∀ j, lo + h j ≤ F (j+1) - F j + h (j+1) ∧
       F (j+1) - F j + h (j+1) ≤ hi + h j)
    (bd : ∀ n, |h 0-h n| ≤ C)
    (t : Tendsto (fun n : ℕ => F n/n) atTop (𝓝 L)) :
    lo ≤ L ∧ L ≤ hi := by
  have z : Tendsto (fun n : ℕ => C/(n:ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have b := fun n hn => average_squeeze F h lo hi C zero step bd n hn
  have l : Tendsto (fun n : ℕ => lo-C/n) atTop (𝓝 lo) := by
    simpa only [sub_zero] using (tendsto_const_nhds (x:=lo)).sub z
  have u : Tendsto (fun n : ℕ => hi+C/n) atTop (𝓝 hi) := by
    simpa only [add_zero] using (tendsto_const_nhds (x:=hi)).add z
  exact ⟨le_of_tendsto_of_tendsto l t ((eventually_gt_atTop 0).mono (fun n hn => (b n hn).1)),
    le_of_tendsto_of_tendsto t u ((eventually_gt_atTop 0).mono (fun n hn => (b n hn).2))⟩

end EdenPolicy
#print axioms EdenPolicy.rounding_step
#print axioms EdenPolicy.counterexample
#print axioms EdenPolicy.policy_sandwich
#print axioms EdenPolicy.telescope
#print axioms EdenPolicy.effective_budget
#print axioms EdenPolicy.average_squeeze
#print axioms EdenPolicy.limit_between
