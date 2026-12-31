import Product

/-! Finite support and finite menus. A one-edge section is its value at zero
plus an increment truncated at the difference between the two endpoint values. -/
open MeasureTheory EdenTensor

noncomputable section
namespace EdenGammaPaths

variable {E ι : Type}

def fee (s : Finset E) (b : ℝ) (w : E → ℝ) : ℝ :=
  (∑ e ∈ s, max 0 (w e)) + b

def cost (p : ι → Finset E) (b : ι → ℝ) (w : E → ℝ) : ℝ :=
  ⨅ i, fee (p i) (b i) w

def clip (p : ι → Finset E) (b : ι → ℝ) (N : ℝ) (w : E → ℝ) : ℝ :=
  min N (cost p b w)

theorem fee_nonneg (s : Finset E) {b : ℝ} (hb : 0 ≤ b) (w : E → ℝ) :
    0 ≤ fee s b w := add_nonneg (Finset.sum_nonneg fun _ _ => le_max_left _ _) hb

theorem fee_measurable (s : Finset E) (b : ℝ) : Measurable (fee s b) := by
  unfold fee
  fun_prop

variable (p : ι → Finset E) (b : ι → ℝ) (hb : ∀ i, 0 ≤ b i)

theorem cost_measurable [Countable ι] : Measurable (cost p b) :=
  Measurable.iInf fun i => fee_measurable (p i) (b i)

include hb in
theorem cost_le (w : E → ℝ) (i : ι) : cost p b w ≤ fee (p i) (b i) w := by
  apply ciInf_le _ i
  refine ⟨0,?_⟩
  rintro _ ⟨j,rfl⟩
  exact fee_nonneg _ (hb j) w

include hb in
theorem cost_nonneg [Nonempty ι] (w : E → ℝ) : 0 ≤ cost p b w :=
  le_ciInf fun i => fee_nonneg _ (hb i) w

variable [DecidableEq E]

theorem fee_fixed {s : Finset E} {e : E} (he : e ∉ s) (r : ℝ) (w : E → ℝ) (y : ℝ) :
    fee s r (Function.update w e y) = fee s r w := by
  unfold fee
  congr 1
  exact Finset.sum_congr rfl fun j hj =>
    by rw [Function.update_of_ne (show j ≠ e from fun h => he (h ▸ hj))]

theorem fee_changes {s : Finset E} {e : E} (he : e ∈ s) (r : ℝ) (w : E → ℝ) (y : ℝ) :
    fee s r (Function.update w e y) = fee s r (Function.update w e 0) + max 0 y := by
  unfold fee
  rw [← Finset.add_sum_erase s _ he, ← Finset.add_sum_erase s (fun j => max 0 ((Function.update w e 0) j)) he]
  have h : ∑ j ∈ s.erase e, max 0 ((Function.update w e y) j) =
      ∑ j ∈ s.erase e, max 0 ((Function.update w e 0) j) :=
    Finset.sum_congr rfl fun j hj => by
      simp only [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  rw [h, Function.update_self, Function.update_self, max_self]
  ring

variable [Nonempty ι] {N : ℝ} (hN : 0 ≤ N)
omit [DecidableEq E] in
include hb hN in
theorem clip_bounds (w : E → ℝ) : 0 ≤ clip p b N w ∧ clip p b N w ≤ N :=
  ⟨le_min hN (cost_nonneg p b hb w), min_le_left _ _⟩

omit [DecidableEq E] [Nonempty ι] in
include hb in
theorem clip_le (w : E → ℝ) (i : ι) :
    clip p b N w ≤ fee (p i) (b i) w :=
  (min_le_right _ _).trans (cost_le p b hb w i)

include hb hN in
theorem clip_slice : Slice (clip p b N) N := by
  intro w e
  let W : ℝ → E → ℝ := fun y => Function.update w e y
  let Y := fun y => clip p b N (W y)
  have yb (y : ℝ) : 0 ≤ Y y ∧ Y y ≤ N := clip_bounds p b hb hN _
  have upper (y : ℝ) : Y y ≤ Y N := by
    refine le_min (yb y).2 (le_ciInf fun i => ?_)
    by_cases he : e ∈ p i
    · change Y y ≤ fee _ _ (Function.update w e N)
      rw [fee_changes he, max_eq_right hN]
      exact (yb y).2.trans (le_add_of_nonneg_left (fee_nonneg _ (hb i) _))
    · change Y y ≤ fee _ _ (Function.update w e N)
      rw [fee_fixed he, ← fee_fixed he _ w y]
      exact clip_le p b hb _ _
  refine ⟨Y 0, Y N - Y 0, sub_nonneg.mpr (upper 0),
    (sub_le_self _ (yb 0).1).trans (yb N).2, ?_⟩
  intro y
  have uy : Y y ≤ Y 0 + max 0 y := by
    apply sub_le_iff_le_add.mp
    refine le_min ((sub_le_self _ (le_max_left _ _)).trans (yb y).2)
      (le_ciInf fun i => ?_)
    have h : Y y ≤ fee (p i) (b i) (Function.update w e y) := clip_le p b hb _ _
    change Y y - max 0 y ≤ fee _ _ (Function.update w e 0)
    by_cases he : e ∈ p i
    · rw [fee_changes he] at h
      exact sub_le_iff_le_add.mpr h
    · rw [fee_fixed he] at h ⊢
      exact (sub_le_self _ (le_max_left _ _)).trans h
  change Y y = Y 0 + min (max y 0) (Y N - Y 0)
  rw [max_comm y, add_min, add_sub_cancel]
  refine le_antisymm (le_min uy (upper y)) ?_
  refine le_min ((min_le_right _ _).trans (yb N).2) (le_ciInf fun i => ?_)
  change min _ _ ≤ fee _ _ (Function.update w e y)
  by_cases he : e ∈ p i
  · rw [fee_changes he]
    exact (min_le_left _ _).trans (add_le_add_left (clip_le p b hb _ _) _)
  · rw [fee_fixed he, ← fee_fixed he _ w N]
    exact (min_le_right _ _).trans (clip_le p b hb _ _)

variable [Fintype E] [Fintype ι]

include hb hN in
theorem clip_pivotal (w : E → ℝ) : ∑ e, credit (clip p b N) N e w ≤ clip p b N w := by
  by_cases h : clip p b N w = N
  · have hz (e : E) : credit (clip p b N) N e w = 0 := by
      rw [credit, if_neg]
      rw [h]
      exact not_lt.mpr (clip_bounds p b hb hN _).2
    rw [Finset.sum_eq_zero (fun e _ => hz e)]
    exact (clip_bounds p b hb hN w).1
  obtain ⟨i, _, hi⟩ := Finset.exists_min_image Finset.univ
    (fun i => fee (p i) (b i) w) Finset.univ_nonempty
  have hw : clip p b N w = fee (p i) (b i) w := by
    have h' : cost p b w < N := lt_of_not_ge fun hc => h (min_eq_left hc)
    exact (min_eq_right h'.le).trans (le_antisymm (cost_le p b hb w i)
      (le_ciInf fun j => hi j (Finset.mem_univ _)))
  have hout (e : E) (he : e ∉ p i) : credit (clip p b N) N e w = 0 := by
    rw [credit, if_neg]
    have hu := clip_le (N := N) p b hb (Function.update w e N) i
    rw [fee_fixed he] at hu
    exact not_lt.mpr (hu.trans hw.ge)
  rw [← Finset.sum_subset (Finset.subset_univ (p i)) (fun e _ => hout e), hw]
  refine le_trans ?_ (le_add_of_nonneg_right (hb i))
  apply Finset.sum_le_sum
  intro e _
  unfold credit base
  split
  · rw [max_comm]
    exact min_le_left _ _
  · exact le_max_left _ _

include hb hN in
theorem finite_clip_moment {t : ℝ} (ht : t < 1) :
    Real.log (∫ w, Real.exp (t * clip p b N w) ∂law E) ≤
      -Real.log (1 - t) * ∫ w, clip p b N w ∂law E :=
  capped_moment hN (measurable_const.min (cost_measurable p b))
    (clip_bounds p b hb hN) (clip_slice p b hb hN) (clip_pivotal p b hb hN) ht

end EdenGammaPaths
