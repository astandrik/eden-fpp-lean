import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SimpRw

/-!
Interface for combining a fine six-row estimate and a coarser signed
seven-row correction. All drift inequalities are explicit hypotheses.
-/
namespace EdenMixed

/-- Under summation each fine defect is paid twice, at half price.
Here R is already multiplied by its positive exponential weight. -/
theorem sum_drift {ι : Type} [Fintype ι]
    (fine correction R : ι → ℝ) (next : Equiv.Perm ι)
    (base : ∀ i, fine i ≤ R i)
    (local_test : ∀ i, correction i + R i/2 + R (next i)/2 ≤ 0) :
    (∑ i, fine i) + (∑ i, correction i) ≤ 0 := by
  have b : (∑ i, fine i) ≤ ∑ i, R i := Finset.sum_le_sum (fun i _ => base i)
  have h : ∑ i, (correction i + R i/2 + R (next i)/2) ≤ 0 :=
    Finset.sum_nonpos fun i _ => local_test i
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib,
      ← Finset.sum_div, ← Finset.sum_div, Equiv.sum_comp next R] at h
  linarith

/-- The two adjacent fine windows collectively see the coarse maximum. -/
theorem positive_windows (x y z g h : ℝ)
    (cover : g*z ≤ x+y) (hg : 0 < g+2*h) (hz : 0 < z) :
    0 < (x+y)/2 + h*z := by
  linarith [mul_pos hg hz]

theorem geom_factor (q : ℝ) (hq : 0 ≤ q) (hq1 : q ≤ 1) (k : ℕ) :
    (k:ℝ) * q^k * (1-q) ≤ q * (1-q^k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Nat.cast_succ]
    have aux := mul_le_mul_of_nonneg_right ih hq
    have r := mul_nonneg (mul_nonneg hq (sub_nonneg.mpr hq1))
      (sub_nonneg.mpr (pow_le_one₀ hq hq1 (n:=k)))
    linarith only [aux,r]

/-- At the cutoff it suffices to add a multiple of the most negative
coarse potential. A simultaneous floor for all words is enough. -/
theorem signed_tail (q t m h start last : ℝ) (k : ℕ)
    (hq : 0 ≤ q) (hq1 : q < 1) (ht : 0 ≤ t) (hm : 0 ≤ m)
    (hmin : -m ≤ h) (s : start ≤ 0)
    (l : (1-q)*last + 2*t*m*q ≤ 0) :
    q^k * start + (1-q^k)*last - 2*k*t*q^k*h ≤ 0 := by
  have b := mul_le_mul_of_nonneg_left (geom_factor q hq hq1.le k)
    (show 0 ≤ 2*t*m by positivity)
  have c := mul_le_mul_of_nonneg_left l
    (sub_nonneg.mpr (pow_le_one₀ hq hq1.le (n:=k)))
  have d := mul_le_mul_of_nonneg_left s
    (show 0 ≤ q^k*(1-q) from mul_nonneg (pow_nonneg hq k) (sub_nonneg.mpr hq1.le))
  have e := mul_le_mul_of_nonneg_left hmin
    (show 0 ≤ 2*(k:ℝ)*t*q^k*(1-q) from
      mul_nonneg (by positivity) (sub_nonneg.mpr hq1.le))
  apply (mul_le_mul_iff_left₀ (sub_pos.mpr hq1)).mp
  rw [zero_mul]
  linarith only [b,c,d,e]
end EdenMixed
