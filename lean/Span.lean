import Mathlib
open Finset
namespace EdenSpan

variable {ι : Type} [Fintype ι]

/-- w n i is the maximum over n+1 consecutive weights starting at i. -/
theorem diminishing (next : Equiv.Perm ι) (w : ℕ → ι → ℝ)
    (step : ∀ n i, w (n+1) i = max (w n i) (w n (next i))) (n : ℕ) :
    (∑ i, w (n+2) i) - (∑ i, w (n+1) i) ≤
    (∑ i, w (n+1) i) - (∑ i, w n i) := by
  have point (i : ι) :
      w (n+2) i - w (n+1) i ≤ w (n+1) (next i) - w n (next i) := by
    have a : w n (next i) ≤ w (n+1) i := by
      rw [step n i]; exact le_max_right _ _
    have b : w n (next i) ≤ w (n+1) (next i) := by
      rw [step n (next i)]; exact le_max_left _ _
    rw [step (n+1) i, sub_le_iff_le_add]
    exact max_le (by linarith) (by linarith)
  have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => point i)
  simpa only [Finset.sum_sub_distrib,Equiv.sum_comp next (w (n+1)),
    Equiv.sum_comp next (w n)] using h

theorem growth (next : Equiv.Perm ι) (w : ℕ → ι → ℝ)
    (base : ∀ i, 0 ≤ w 0 i)
    (step : ∀ n i, w (n+1) i = max (w n i) (w n (next i))) (n : ℕ) :
    ((n:ℝ)+2) * ((∑ i, w (n+1) i) - (∑ i, w n i)) ≤ ∑ i, w (n+1) i := by
  induction n with
  | zero =>
    have h : ∑ i, w 1 i ≤ ∑ i, (w 0 i + w 0 (next i)) := by
      apply Finset.sum_le_sum
      intro i _
      rw [step 0 i]
      exact max_le (le_add_of_nonneg_right (base _)) (le_add_of_nonneg_left (base _))
    rw [Finset.sum_add_distrib, Equiv.sum_comp next (w 0)] at h
    norm_num
    linarith
  | succ n ih =>
    rw [Nat.cast_succ]
    have h := mul_le_mul_of_nonneg_left (diminishing next w step n)
      (show 0 ≤ (n:ℝ)+2 by positivity)
    linarith

theorem sum_gap (next : Equiv.Perm ι) (w : ℕ → ι → ℝ)
    (step : ∀ n i, w (n+1) i = max (w n i) (w n (next i))) (n : ℕ) :
    ∑ i, |w n i - w n (next i)| =
      2 * ((∑ i, w (n+1) i) - (∑ i, w n i)) := by
  have e (i : ι) : |w n i - w n (next i)| =
      2 * w (n+1) i - w n i - w n (next i) := by
    rw [step n i]
    rcases le_total (w n i) (w n (next i)) with h|h
    · rw [max_eq_right h,abs_of_nonpos (sub_nonpos.mpr h)]
      ring
    · rw [max_eq_left h,abs_of_nonneg (sub_nonneg.mpr h)]
      ring
  simp_rw [e, Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [Equiv.sum_comp next (w n)]
  ring

/-- Given the numerical line envelope for a nine-row comparison, its
sum is nonpositive. This is the cyclic summation step only.
The proposed constants are from @TheBeems, desk 4967. -/
theorem sum_nine (next : Equiv.Perm ι) (w : ℕ → ι → ℝ)
    (base : ∀ i, 0 ≤ w 0 i)
    (step : ∀ n i, w (n+1) i = max (w n i) (w n (next i))) (A : ι → ℝ)
    (bound : ∀ i, A i ≤ -4398398 * w 8 i + 10637000 * |w 7 i - w 7 (next i)|) :
    9 * (∑ i, A i) ≤ -18311582 * (∑ i, w 8 i) := by
  have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => bound i)
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, sum_gap next w step 7] at h
  have g := growth next w base step 7
  norm_num at g h
  linarith
end EdenSpan
