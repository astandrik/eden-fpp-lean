import WallBaseTableBridge
import Product
/-! Memorylessness for a finite set of active coordinates in a static product field. -/
open MeasureTheory ProbabilityTheory Set Real Filter
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open OAI.PlanarFPP EdenLower
open EdenTensor
noncomputable section
namespace EdenRace
variable {E : Type} [Fintype E] [DecidableEq E]

omit [Fintype E] [DecidableEq E] in
lemma bind {s : Set (E → ℝ)} {g : (E → ℝ) → ℝ} (hs : MeasurableSet s) (hg : BM g) :
    BM (s.indicator g) := by
  obtain ⟨hm,C,hC⟩ := hg
  refine ⟨hm.indicator hs,C,fun w ↦ ?_⟩
  by_cases hw : w ∈ s
  · rw [indicator_of_mem hw]
    exact hC w
  · rw [indicator_of_notMem hw,norm_zero]
    exact (norm_nonneg _).trans (hC w)

/-- Exact identity on a half-line. The strict lower boundary excludes ties. -/
lemma tail_one (t : ℝ) (ht : 0 ≤ t) (f : ℝ → ℝ) :
    (∫ x, (Ioi t).indicator f x ∂rho) = exp (-t) * ∫ x, f (t+x) ∂rho := by
  rw [rhoIntegral,rhoIntegral,integral_Ici_eq_integral_Ioi,
    integral_Ici_eq_integral_Ioi]
  have h : (fun x ↦ exp (-x) * (Ioi t).indicator f x) =
      (Ioi t).indicator (fun x ↦ exp (-x) * f x) := by
    ext x
    by_cases hx : x ∈ Ioi t <;> simp [hx]
  rw [h,integral_indicator measurableSet_Ioi,
    Measure.restrict_restrict_of_subset (Ioi_subset_Ioi ht),← integral_const_mul,
    ← integral_indicator measurableSet_Ioi, ← integral_indicator measurableSet_Ioi,
    ← integral_add_left_eq_self _ t]
  apply integral_congr_ae
  filter_upwards with x
  by_cases hx : 0 < x
  · rw [indicator_of_mem (mem_Ioi.mpr (lt_add_of_pos_right _ hx)),
      indicator_of_mem (mem_Ioi.mpr hx),neg_add,Real.exp_add,mul_assoc]
  · rw [indicator_of_notMem (show t + x ∉ Ioi t by simp [hx]),
      indicator_of_notMem (show x ∉ Ioi (0 : ℝ) from hx)]

def above (A : Finset E) (t : ℝ) : Set (E → ℝ) := {w | ∀ i ∈ A, t < w i}

def shift (A : Finset E) (t : ℝ) (w : E → ℝ) (i : E) :=
  if i ∈ A then t + w i else w i

omit [DecidableEq E] in
lemma above_meas (A : Finset E) (t : ℝ) : MeasurableSet (above A t) := by
  unfold above
  simp only [Set.ofPred_forall]
  exact MeasurableSet.iInter fun i ↦ MeasurableSet.iInter fun _ ↦
    measurableSet_lt measurable_const (measurable_pi_apply i)

omit [Fintype E] in
lemma shift_meas (A : Finset E) (t : ℝ) : Measurable (shift A t) := by
  apply measurable_pi_lambda
  intro i
  by_cases h : i ∈ A
  · simp only [shift,if_pos h]
    exact measurable_const.add (measurable_pi_apply i)
  · simp only [shift,if_neg h]
    exact measurable_pi_apply i

lemma tail_coord (i : E) (t : ℝ) (ht : 0 ≤ t) {g : (E → ℝ) → ℝ} (hg : BM g) :
    (∫ w, {w : E → ℝ | t < w i}.indicator g w ∂law E) =
      exp (-t) * ∫ w, g (shift {i} t w) ∂law E := by
  change _ = _ * ∫ w, (g ∘ shift {i} t) w ∂law E
  rw [← refresh_integral i (bind (measurableSet_lt measurable_const
      (measurable_pi_apply i)) hg),
    ← refresh_integral i (hg.comp (shift_meas {i} t)),← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with w
  have hw : (fun y ↦ {w : E → ℝ | t < w i}.indicator g (Function.update w i y)) =
      (Ioi t).indicator (fun y ↦ g (Function.update w i y)) := by
    ext y
    by_cases hy : t < y <;> simp [Set.indicator,hy]
  rw [hw,tail_one t ht]
  congr 1
  apply integral_congr_ae
  filter_upwards with y
  simp only [Function.comp_apply]
  congr 1
  ext j
  by_cases hj : j = i
  · subst j
    simp [shift]
  · simp [shift,hj]

lemma tail_block (A : Finset E) (t : ℝ) (ht : 0 ≤ t) {g : (E → ℝ) → ℝ} (hg : BM g) :
    (∫ w, (above A t).indicator g w ∂law E) =
      exp (-(A.card : ℝ)*t) * ∫ w, g (shift A t w) ∂law E := by
  induction A using Finset.induction_on generalizing g with
  | empty =>
    have he (w : E → ℝ) : shift ∅ t w = w := by ext; simp [shift]
    simp [above,he]
  | @insert i A hi ih =>
    let U := {w : E → ℝ | t < w i}
    have he : above (insert i A) t = U ∩ above A t := by
      ext w
      simp [above,U]
    have hshift : (fun w ↦ (above A t).indicator g (shift {i} t w)) =
        (above A t).indicator (g ∘ shift {i} t) := by
      ext w
      have hm : shift {i} t w ∈ above A t ↔ w ∈ above A t := by
        have hn : ∀ j ∈ A, shift {i} t w j = w j :=
          fun j hj ↦ by simp [shift,show j ≠ i by rintro rfl; contradiction]
        simp only [above,mem_ofPred_eq]
        exact forall_congr' fun j ↦ forall_congr' fun hj ↦ by rw [hn j hj]
      by_cases hw : w ∈ above A t
      · rw [indicator_of_mem (hm.mpr hw),indicator_of_mem hw]
        rfl
      · rw [indicator_of_notMem (mt hm.mp hw),indicator_of_notMem hw]
    have hcomp (w : E → ℝ) : shift {i} t (shift A t w) = shift (insert i A) t w := by
      ext j
      by_cases hj : j = i
      · subst j
        simp [shift,hi]
      · simp [shift,hj]
    have hinter : (U ∩ above A t).indicator g = U.indicator ((above A t).indicator g) := by
      ext w
      by_cases hw : w ∈ U
      · rw [indicator_of_mem hw]
        by_cases h : w ∈ above A t
        · rw [indicator_of_mem (mem_inter hw h),indicator_of_mem h]
        · rw [indicator_of_notMem (fun z ↦ h z.2),indicator_of_notMem h]
      · rw [indicator_of_notMem (fun z ↦ hw z.1),indicator_of_notMem hw]
    rw [he,hinter,tail_coord i t ht (bind (above_meas A t) hg),
      hshift,ih (hg.comp (shift_meas {i} t)),Finset.card_insert_of_notMem hi,
      ← mul_assoc,← Real.exp_add]
    push_cast
    rw [show -t + -(A.card:ℝ)*t = -((A.card:ℝ)+1)*t by ring]
    simp only [Function.comp_apply,hcomp]
end EdenRace
end
