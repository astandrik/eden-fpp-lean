import RaceTail
/-! The sector integral and partition into winning clocks. -/
open MeasureTheory ProbabilityTheory Set Real Filter
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open OAI.PlanarFPP EdenLower
open EdenTensor
noncomputable section
namespace EdenRace
variable {E : Type} [Fintype E] [DecidableEq E]

def win (A : Finset E) (i : E) : Set (E → ℝ) :=
  {w | ∀ j ∈ A.erase i, w i < w j}

/-- Inverse substitution in the sector won by i. Inactive coordinates are untouched.
The fresh coordinate w i is discarded. -/
def start (A : Finset E) (i : E) (t : ℝ) (w : E → ℝ) : E → ℝ :=
  Function.update (shift (A.erase i) t w) i t

lemma win_meas (A : Finset E) (i : E) : MeasurableSet (win A i) := by
  unfold win
  simp only [Set.ofPred_forall]
  exact MeasurableSet.iInter fun j ↦ MeasurableSet.iInter fun _ ↦
    measurableSet_lt (measurable_pi_apply i) (measurable_pi_apply j)

omit [Fintype E] in
lemma win_update (A : Finset E) (i : E) (w : E → ℝ) (t : ℝ) :
    Function.update w i t ∈ win A i ↔ w ∈ above (A.erase i) t := by
  simp only [win,above,mem_ofPred_eq,Function.update_self]
  exact forall_congr' fun j ↦ forall_congr' fun hj ↦ by
    rw [Function.update_of_ne (Finset.ne_of_mem_erase hj)]

theorem sector (A : Finset E) (i : E) (hi : i ∈ A) {g : (E → ℝ) → ℝ} (hg : BM g) :
    (∫ w, (win A i).indicator g w ∂law E) =
      ∫ t in Ioi (0 : ℝ), exp (-(A.card:ℝ)*t) *
        ∫ w, g (start A i t w) ∂law E := by
  have hb := bind (win_meas A i) hg
  have hi' : Integrable (Function.uncurry (fun w : E → ℝ ↦ fun x : ℝ ↦
      (win A i).indicator g (Function.update w i x))) ((law E).prod rho) :=
    (hb.comp (show Measurable (fun z : (E → ℝ) × ℝ ↦ Function.update z.1 i z.2)
      from measurable_update')).integrable _
  rw [← refresh_integral i hb,integral_integral_swap hi',rhoIntegral,
    integral_Ici_eq_integral_Ioi]
  refine setIntegral_congr_fun measurableSet_Ioi ?_
  intro t ht
  let G (w : E → ℝ) := g (Function.update w i t)
  have hg' : BM G := hg.comp (show Measurable (fun w : E → ℝ ↦ Function.update w i t)
    from measurable_update'.comp (measurable_id.prodMk measurable_const))
  have he : (fun w ↦ (win A i).indicator g (Function.update w i t)) =
      (above (A.erase i) t).indicator G := by
    ext w
    by_cases hw : w ∈ above (A.erase i) t
    · rw [indicator_of_mem ((win_update A i w t).mpr hw),indicator_of_mem hw]
    · rw [indicator_of_notMem (mt (win_update A i w t).mp hw),indicator_of_notMem hw]
  dsimp only
  rw [he,tail_block _ t (le_of_lt ht) hg',← mul_assoc,← Real.exp_add]
  have hc : ((A.erase i).card:ℝ) + 1 = A.card := by
    exact_mod_cast Finset.card_erase_add_one hi
  rw [show -t + -((A.erase i).card:ℝ)*t = -(A.card:ℝ)*t by rw [← hc]; ring]
  rfl

lemma distinct (i j : E) (h : j ≠ i) : ∀ᵐ w ∂law E, w i ≠ w j := by
  have hr := refresh i
  have hm : MeasurableSet {w : E → ℝ | w i ≠ w j} :=
    (measurableSet_eq_fun (measurable_pi_apply i) (measurable_pi_apply j)).compl
  rw [← hr.map_eq,ae_map_iff hr.measurable.aemeasurable hm]
  apply (Measure.ae_prod_iff_ae_ae (hr.measurable hm)).mpr
  filter_upwards with w
  simp only [Function.update_self,Function.update_of_ne h]
  rw [ae_iff]
  apply (show rho ≪ (volume : Measure ℝ) from withDensity_absolutelyContinuous _ _)
  simp

lemma unique : ∀ᵐ w ∂law E, Function.Injective w := by
  have hall : ∀ᵐ w ∂law E, ∀ i j, j ≠ i → w i ≠ w j := by
    refine ae_all_iff.mpr fun i ↦ ae_all_iff.mpr fun j ↦ ?_
    by_cases h : j = i
    · subst j
      simp
    · simpa [h] using distinct i j h
  filter_upwards [hall] with w hw
  exact fun {i j} hij ↦ by_contra fun h ↦ hw i j (Ne.symm h) hij

omit [Fintype E] in
lemma partition_win (A : Finset E) (ha : A.Nonempty) (w : E → ℝ) (hw : Function.Injective w)
    (g : (E → ℝ) → ℝ) : g w = ∑ i ∈ A, (win A i).indicator g w := by
  obtain ⟨i,hi,least⟩ := Finset.exists_min_image A w ha
  have win_i : w ∈ win A i := by
    intro j hj
    exact lt_of_le_of_ne (least j (Finset.mem_of_mem_erase hj))
      (hw.ne (Finset.ne_of_mem_erase hj).symm)
  rw [Finset.sum_eq_single_of_mem i hi,indicator_of_mem win_i]
  intro j hj hji
  refine indicator_of_notMem ?_ _
  intro bad
  exact (not_lt.mpr (least j hj)) (bad i (Finset.mem_erase.mpr ⟨hji.symm,hi⟩))

/-- Integrate any bounded measurable observable by the winning clock and its time. -/
theorem first_event (A : Finset E) (ha : A.Nonempty) {g : (E → ℝ) → ℝ} (hg : BM g) :
    (∫ w, g w ∂law E) = ∑ i ∈ A, ∫ t in Ioi (0 : ℝ), exp (-(A.card:ℝ)*t) *
        ∫ w, g (start A i t w) ∂law E := by
  calc
    _ = ∫ w, ∑ i ∈ A, (win A i).indicator g w ∂law E := by
      apply integral_congr_ae
      filter_upwards [unique] with w hw
      exact partition_win A ha w hw g
    _ = _ := by
      rw [integral_finsetSum A (fun i _ ↦ (bind (win_meas A i) hg).integrable _)]
      exact Finset.sum_congr rfl fun i hi ↦ sector A i hi hg
end EdenRace
end
