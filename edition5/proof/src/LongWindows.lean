import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Algebra
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SimpRw

/-!
Arbitrarily many signed transfers. The conditions concern actual scalar
functions on a finite cyclic index set. No enumeration or stochastic
coupling is assumed to follow from this module.
-/
namespace EdenLong

variable {ι : Type} [Fintype ι]

/-- At every stage charge half of each previous residual to each
extension. The residuals supplied here already include their weights. -/
theorem budget (next : Equiv.Perm ι) (D U : ℕ → ι → ℝ)
    (initial : ∀ i, U 0 i = 0) (n : ℕ)
    (step : ∀ k < n, ∀ i,
      D k i + U k i/2 + U k (next i)/2 ≤ U (k+1) i) :
    (∑ k ∈ Finset.range n, ∑ i, D k i) ≤ ∑ i, U n i := by
  induction n with
  | zero => simp [initial]
  | succ n ih =>
    have prev := ih (fun k hk => step k (by omega))
    have add := Finset.sum_le_sum (s := Finset.univ)
      (fun i _ => step n (by omega) i)
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.sum_div,
      ← Finset.sum_div, Equiv.sum_comp next (U n)] at add
    rw [Finset.sum_range_succ]
    linarith only [prev, add]

theorem close (next : Equiv.Perm ι) (D U : ℕ → ι → ℝ)
    (n : ℕ) (initial : ∀ i, U 0 i = 0)
    (step : ∀ k < n, ∀ i, D k i + U k i/2 + U k (next i)/2 ≤ U (k+1) i)
    (exit : ∀ i, U n i ≤ 0) :
    (∑ k ∈ Finset.range n, ∑ i, D k i) ≤ 0 :=
  (budget next D U initial n step).trans (Finset.sum_nonpos (fun i _ => exit i))

/-- W r i is the maximum of the positive row weights over the window
of length r starting at i. Set W 0 i = 0. -/
def mass (W : ℕ → ι → ℝ) (r : ℕ) : ℝ := ∑ i, W r i

/-- Two overlapping windows have a union and an intersection.
The maximum over the latter is at most the smaller of the two maxima. -/
theorem concave (next : Equiv.Perm ι) (W : ℕ → ι → ℝ)
    (unite : ∀ r i, W (r+2) i = max (W (r+1) i) (W (r+1) (next i)))
    (inside : ∀ r i, W r (next i) ≤ min (W (r+1) i) (W (r+1) (next i)))
    (r : ℕ) :
    mass W (r+2) + mass W r ≤ 2 * mass W (r+1) := by
  have point : ∀ i, W (r+2) i + W r (next i) ≤
      W (r+1) i + W (r+1) (next i) := by
    intro i
    rw [unite, ← max_add_min (W (r+1) i) (W (r+1) (next i))]
    exact add_le_add_right (inside r i) _
  have s := Finset.sum_le_sum (s := Finset.univ) (fun i _ => point i)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib,
      Equiv.sum_comp next (W r), Equiv.sum_comp next (W (r+1))] at s
  unfold mass
  linarith only [s]

theorem slope (S : ℕ → ℝ) (hz : 0 ≤ S 0)
    (hc : ∀ r, S (r+2) + S r ≤ 2*S (r+1)) (d : ℕ) :
    (d:ℝ)*(S (d+1)-S d) ≤ S d := by
  induction d with
  | zero => simpa
  | succ d ih =>
    push_cast
    have e := mul_le_mul_of_nonneg_left (hc d) (Nat.cast_nonneg (α:=ℝ) d)
    linarith only [hc d,e,ih]

theorem ratio (S : ℕ → ℝ) (hz : 0 ≤ S 0)
    (hc : ∀ r, S (r+2) + S r ≤ 2*S (r+1)) (d k : ℕ) :
    (d:ℝ)*S (d+k) ≤ ((d:ℝ)+k)*S d := by
  have dec : ∀ j, S (d+j+1)-S (d+j) ≤ S (d+1)-S d := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [← Nat.add_assoc]
      linarith only [hc (d+j),ih]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← Nat.add_assoc]
    push_cast
    have inc := mul_le_mul_of_nonneg_left (dec k) (Nat.cast_nonneg (α:=ℝ) d)
    linarith only [inc,ih,slope S hz hc d]

/-- Linear weights d+k suffice in the positivity test. Only the base
coefficient is unrestricted. A positive signed minimum may be lowered
to zero. This lemma even allows a one-row base. -/
theorem weighted (V W : ℕ → ι → ℝ) (m : ℕ → ℝ) (d n : ℕ)
    (hz : 0 ≤ mass W 0)
    (hc : ∀ r, mass W (r+2) + mass W r ≤ 2 * mass W (r+1))
    (bounds : ∀ k < n, ∀ i, m k * W (d+k) i ≤ V k i)
    (sign : ∀ k < n, k ≠ 0 → m k ≤ 0) :
    (∑ k ∈ Finset.range n, ((d:ℝ)+k)*m k) * mass W d ≤
      (d:ℝ) * (∑ k ∈ Finset.range n, ∑ i, V k i) := by
  rw [Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro k hk
  have kn := Finset.mem_range.mp hk
  have small : m k * mass W (d+k) ≤ ∑ i, V k i := by
    unfold mass
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i _ => bounds k kn i)
  refine le_trans ?_ (mul_le_mul_of_nonneg_left small (Nat.cast_nonneg d))
  by_cases zero : k = 0
  · subst k
    simp
    exact le_of_eq (by ring)
  · have use := mul_le_mul_of_nonpos_left (ratio (mass W) hz hc d k) (sign k kn zero)
    linarith only [use]

theorem positive (V W : ℕ → ι → ℝ) (m : ℕ → ℝ) (d n : ℕ)
    (hz : 0 ≤ mass W 0) (hw : 0 < mass W d)
    (hc : ∀ r, mass W (r+2) + mass W r ≤ 2 * mass W (r+1))
    (bounds : ∀ k < n, ∀ i, m k * W (d+k) i ≤ V k i)
    (sign : ∀ k < n, k ≠ 0 → m k ≤ 0)
    (check : 0 < ∑ k ∈ Finset.range n, ((d:ℝ)+k)*m k) :
    0 < ∑ k ∈ Finset.range n, ∑ i, V k i := by
  have good := lt_of_lt_of_le (mul_pos check hw) (weighted V W m d n hz hc bounds sign)
  exact pos_of_mul_pos_right good (Nat.cast_nonneg d)

end EdenLong
