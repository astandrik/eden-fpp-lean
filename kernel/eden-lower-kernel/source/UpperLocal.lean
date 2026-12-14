import UpperField

/-! Bellman inequality with only finitely many selected exits on the full product law. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenUpper
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

variable {E : Type} [Fintype E] {u : E → Edge}

/-- Costs of inactive edges are unchanged. The winner costs at most t and the
others increase by at most t. All prices here use the nonnegative representative. -/
structure Change (u : E → Edge) (i : E) (t : ℝ) (w z : Sample) : Prop where
  winner : weights z (u i) ≤ t
  increase : ∀ e, weights z e ≤ t + weights w e
  fixed : ∀ e, e ∉ Set.range u → weights z e = weights w e

lemma change_paste [DecidableEq E] (hu : Function.Injective u) (y : Remainder u)
    (i : E) {t : ℝ} (ht : 0 < t) (x : E → ℝ) :
    Change u i t (paste u y x) (paste u y (start Finset.univ i t x)) := by
  refine ⟨?_,?_,?_⟩
  · simp [weights,paste_on hu,start,max_eq_right ht.le]
  · intro e
    by_cases he : e ∈ Set.range u
    · obtain ⟨j,rfl⟩ := he
      simp only [weights,paste_on hu]
      refine max_le (add_nonneg ht.le (le_max_left _ _)) ?_
      by_cases hj : j = i
      · subst j
        simp [start]
      · simp [start,shift,hj]
    · simp only [weights,paste_off _ _ _ he]
      exact le_add_of_nonneg_left ht.le
  · intro e he
    simp only [weights,paste_off _ _ _ he]

theorem local_mean [Nonempty E] (hu : Function.Injective u)
    (g : Sample → ℝ) (h : E → Sample → ℝ)
    (hg : BM g) (hh : ∀ i, BM (h i)) (gn : ∀ w, 0 ≤ g w)
    (step : ∀ i, ∀ t : ℝ, 0 < t → ∀ w z, Change u i t w z → g z ≤ t + h i w) :
    (Fintype.card E:ℝ) * (∫ w, g w ∂law) ≤ 1 + ∑ i, ∫ w, h i w ∂law := by
  classical
  have bound (y : Remainder u) :
      (Fintype.card E:ℝ) * condition u g y ≤ 1 + ∑ i, condition u (h i) y := by
    have hm : Measurable (paste u y) :=
      (paste_meas u).comp (measurable_const.prodMk measurable_id)
    exact finite_mean (g ∘ paste u y) (fun i ↦ h i ∘ paste u y) (hg.comp hm)
      (fun i ↦ (hh i).comp hm) (fun _ ↦ gn _) (fun i t ht x _ ↦
        step i t ht _ _ (change_paste hu y i ht x))
  have hi := (condition_bm u hg).integrable (rest u)
  have hj (i : E) : Integrable (condition u (h i)) (rest u) := (condition_bm u (hh i)).integrable _
  have hs := integrable_finsetSum Finset.univ (fun i _ ↦ hj i)
  have le := integral_mono (hi.const_mul (Fintype.card E : ℝ))
    ((integrable_const 1).add hs) bound
  simp only [Pi.add_apply] at le
  rw [integral_const_mul,condition_law hu hg,integral_add (integrable_const _) hs,
    integral_finsetSum _ (fun i _ ↦ hj i)] at le
  simpa only [condition_law hu (hh _),integral_const,probReal_univ,one_smul] using le

end EdenUpper
end
