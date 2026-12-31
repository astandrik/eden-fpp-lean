import BandSummary
import AxisBounds

/-! The union and marginal lemmas of the previous edition, restricted
to their general forms. Each event uses the same physical sample. -/
noncomputable section
open MeasureTheory
namespace EdenBands
set_option autoImplicit false

section Sum
open OAI.PlanarFPP ProbabilityTheory EdenAxis
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability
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

theorem scaled (k : ℕ) (q u : ℝ) (hq : 1 ≤ q)
    (hu : u < EdenFitted.Rate.odd3 (q-1) - (k:ℝ)*0.6931471808) :
    Real.exp u ≤ q/2^k := by
  have pos : 0 < q := lt_of_lt_of_le zero_lt_one hq
  apply le_of_lt
  apply (Real.lt_log_iff_exp_lt (by positivity)).mp
  rw [Real.log_div pos.ne' (by positivity), Real.log_pow]
  have a := EdenFitted.Rate.log_lb (x := q-1) (sub_nonneg.mpr hq)
  rw [show 1+(q-1) = q by ring] at a
  have b := mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le (Nat.cast_nonneg (α := ℝ) k)
  linarith only [hu, a, b]


end Sum
open IndependentAxis
local instance : IsProbabilityMeasure IndependentAxis.law := IndependentAxis.probability
theorem marginals {n : ℕ} {a b p : ℝ}
    (h : p ≤ law.real {w | a ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ b}) :
    p ≤ law.real {w | a ≤ line n w ∧ line n w ≤ b} ∧
    p ≤ law.real {w | a ≤ passage n w ∧ passage n w ≤ b} := by
  constructor
  · refine h.trans (measureReal_mono ?_)
    exact fun _ t ↦ ⟨t.1, t.2.1.trans t.2.2⟩
  · refine h.trans (measureReal_mono ?_)
    exact fun _ t ↦ ⟨t.1.trans t.2.1, t.2.2⟩


theorem early_on_field {n : ℕ} (a : ℝ) :
    law.real {w | line n w < a} = EdenAxis.law.real {w | EdenAxis.line n w < a} :=
  IndependentAxis.pair n (fun l _ ↦ l < a)
theorem late_on_field {n : ℕ} (b : ℝ) :
    law.real {w | b < passage n w} = EdenAxis.law.real {w | b < EdenAxis.point n w} :=
  IndependentAxis.pair n (fun _ t ↦ b < t)

theorem mean (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41303255/100 := by
  rw [IndependentAxis.raw_mean]
  refine ⟨?_,mean_top lo hi⟩
  have h := EdenAxis.mu_le_mean 1000000
  rw [Nat.cast_ofNat] at h
  unfold lower at lo
  linarith only [lo,h]

end EdenBands
#print axioms EdenBands.window
#print axioms EdenBands.marginals
#print axioms EdenBands.mean
