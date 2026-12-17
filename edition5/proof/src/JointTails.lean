import SquareTails
import LegacyTails
import MeanV4
import AxisBounds

/-! The first exit and the late arrival use one field. The joint estimate
is Boole's inequality applied to the two failure events. -/
open MeasureTheory ProbabilityTheory Filter EdenAxis
noncomputable section
namespace EdenV4
set_option autoImplicit false
set_option maxHeartbeats 2500000
local instance : IsProbabilityMeasure law := OAI.PlanarFPP.exponentialProductLaw_environment.probability

theorem window {n : ℕ} {a b f g : ℝ} (hf : law.real {w | line n w < a} ≤ f)
    (hg : law.real {w | b < point n w} ≤ g) :
    1 - (f+g) ≤ IndependentAxis.law.real {w |
      a ≤ IndependentAxis.line n w ∧ IndependentAxis.line n w ≤ IndependentAxis.passage n w ∧
      IndependentAxis.passage n w ≤ b} := by
  rw [IndependentAxis.pair n (fun l t => a ≤ l ∧ l ≤ t ∧ t ≤ b)]
  let U := {w | line n w < a}
  let V := {w | b < point n w}
  let C := {w | a ≤ line n w ∧ line n w ≤ point n w ∧ point n w ≤ b}
  have h : Set.univ ⊆ (U ∪ V) ∪ C := by
    intro w _
    by_cases hu : line n w < a
    · exact Or.inl (Or.inl hu)
    by_cases hv : b < point n w
    · exact Or.inl (Or.inr hv)
    exact Or.inr ⟨le_of_not_gt hu,cover n w,le_of_not_gt hv⟩
  have u := (measureReal_mono (μ := law) h).trans (measureReal_union_le _ _)
  rw [probReal_univ] at u
  have v : law.real (U ∪ V) ≤ f+g := (measureReal_union_le U V).trans (add_le_add hf hg)
  change 1 - (f+g) ≤ law.real C
  linarith only [u,v]

theorem fast_one (lo : 394763709667 / 1000000000000 < mu) :
    law.real {w | line 1000000 w < 390000} ≤ 21/10000000 := by
  have h := fast (n := 1000000) (by decide +kernel) (s := 122/10000) (by norm_num) lo.le 390000
  rw [Nat.cast_ofNat,show (8:ℝ)*1000000 = 8000000 by norm_num] at h
  exact h.trans fast_scalar

theorem slow_one (hi : mu ≤ 25000000000000000000 / 60980195994378997037) :
    law.real {w | 418000 < point 1000000 w} ≤ 169/10000000 :=
  (slow (t := 724/100000) (by norm_num) (by norm_num) (mean_high_of_bound hi).le 418000).trans
    slow_scalar

theorem sharp (lo : 394763709667 / 1000000000000 < mu)
    (hi : mu ≤ 25000000000000000000 / 60980195994378997037) :
    999981/1000000 ≤ IndependentAxis.law.real {w |
      390000 ≤ IndependentAxis.line 1000000 w ∧
      IndependentAxis.line 1000000 w ≤ IndependentAxis.passage 1000000 w ∧
      IndependentAxis.passage 1000000 w ≤ 418000} :=
  le_trans (by norm_num) (window (fast_one lo) (slow_one hi))

theorem wide (lo : 394763709667 / 1000000000000 < mu)
    (hi : mu ≤ 25000000000000000000 / 60980195994378997037) :
    1 - 1/10^54 ≤ IndependentAxis.law.real {w |
      384327 ≤ IndependentAxis.line 1000000 w ∧
      IndependentAxis.line 1000000 w ≤ IndependentAxis.passage 1000000 w ∧
      IndependentAxis.passage 1000000 w ≤ 435712} := by
  have f := fast (n := 1000000) (by decide +kernel) (s := 27/1000) (by norm_num) lo.le 384327
  rw [Nat.cast_ofNat,show (8:ℝ)*1000000 = 8000000 by norm_num] at f
  have g := slow (t := 724/100000) (by norm_num) (by norm_num) (mean_high_of_bound hi).le 435712
  exact le_trans (by norm_num) (window (f.trans older_fast) (g.trans older_slow))

end EdenV4
#print axioms EdenV4.window
#print axioms EdenV4.fast_one
#print axioms EdenV4.slow_one
#print axioms EdenV4.sharp
#print axioms EdenV4.wide
