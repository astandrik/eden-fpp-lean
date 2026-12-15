import GammaFinite
import AxisBridge

/-! Lift a finite menu to the infinite lattice. A single option supplies an integrable
bound for both the costs and the exponentials, without a restriction on path length. -/
open MeasureTheory ProbabilityTheory OAI.PlanarFPP EdenAxis
noncomputable section
namespace EdenGammaPaths

local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def F {ι : Type} (paths : ι → Finset Edge) (toll : ι → ℝ) (w : Sample) : ℝ :=
  ⨅ i, (∑ e ∈ paths i, max 0 (w e)) + toll i

theorem map_projection (S : Finset Edge) :
    Measure.map (S.restrict (π := fun _ => ℝ)) law = EdenTensor.law ↥S :=
  Measure.infinitePi_map_restrict (fun _ : Edge => expMeasure 1)

theorem integral_projection (S : Finset Edge) {f : (↥S → ℝ) → ℝ} (hf : Measurable f) :
    (∫ v, f v ∂EdenTensor.law ↥S) = ∫ w, f (S.restrict w) ∂law := by
  rw [← map_projection]
  exact integral_map S.measurable_restrict.aemeasurable hf.aestronglyMeasurable

/-- Finite alternatives use a common finite support, even if some are empty. -/
theorem lattice_clip_moment {ι : Type} [Fintype ι] [Nonempty ι] (p : ι → Finset Edge)
    (b : ι → ℝ) (hb : ∀ i, 0 ≤ b i) {N t : ℝ} (hN : 0 ≤ N) (ht : t < 1) :
    Real.log (∫ w, Real.exp (t * clip p b N w) ∂law) ≤
      -Real.log (1 - t) * ∫ w, clip p b N w ∂law := by
  let S := Finset.univ.biUnion p
  let P : ι → Finset ↥S := fun i => Finset.univ.filter fun e => e.val ∈ p i
  have same (w : Sample) : clip P b N (S.restrict w) = clip p b N w := by
    unfold clip cost
    congr 1
    apply iInf_congr
    intro i
    unfold fee
    congr 1
    apply Finset.sum_bij (fun e _ => e.val)
    · exact fun _ he => (Finset.mem_filter.mp he).2
    · exact fun _ _ _ _ => Subtype.ext
    · intro e he
      refine ⟨⟨e, Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, he⟩⟩, ?_, rfl⟩
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, he⟩
    · exact fun _ _ => rfl
  have hm : Measurable (clip P b N) := measurable_const.min (cost_measurable P b)
  have h := finite_clip_moment P b hb hN ht
  rw [integral_projection S (f := fun v => Real.exp (t * clip P b N v))
      (measurable_const.mul hm).exp,
      integral_projection S hm] at h
  simpa only [same] using h

theorem fee_integrable (S : Finset Edge) (b : ℝ) : Integrable (fee S b) law := by
  have hi : Integrable (fun x : ℝ => max 0 x) (expMeasure 1) := by
    apply (OAI.CompanionFPP.integrable_exponential_pow 1).congr
    filter_upwards [rateOne_ae_positive] with x hx
    exact (pow_one x).trans (max_eq_right hx.le).symm
  have hm (e : Edge) : Integrable (fun w : Sample => max 0 (w e)) law := by
    have h : Integrable (fun x : ℝ => max 0 x)
        (Measure.map (fun w : Sample => w e) law) := by
      rw [exponentialProductLaw_environment.marginal]
      exact hi
    exact h.comp_measurable (measurable_pi_apply e)
  exact (integrable_finsetSum S (fun e _ => hm e)).add (integrable_const b)

theorem fee_exp_integrable (S : Finset Edge) (b : ℝ) {t : ℝ} (ht : t < 1) :
    Integrable (fun w : Sample => Real.exp (t * fee S b w)) law := by
  have hi : Integrable (fun x : ℝ => Real.exp (t * max 0 x)) (expMeasure 1) := by
    apply (OAI.CompanionFPP.integrable_exponential t ht).congr
    filter_upwards [rateOne_ae_positive] with x hx
    rw [max_eq_right hx.le]
  have hp : Integrable (fun v : ↥S → ℝ => ∏ e, Real.exp (t * max 0 (v e)))
      (Measure.map (S.restrict (π := fun _ => ℝ)) law) := by
    rw [map_projection]
    exact Integrable.fintype_prod (f := fun _ : ↥S => fun x : ℝ => Real.exp (t * max 0 x))
      (μ := fun _ : ↥S => expMeasure 1) (fun _ => hi)
  apply ((hp.comp_measurable S.measurable_restrict).mul_const (Real.exp (t * b))).congr
  filter_upwards with w
  change (∏ e : ↥S, Real.exp (t * max 0 (w e))) * Real.exp (t * b) =
    Real.exp (t * fee S b w)
  rw [fee, mul_add, Real.exp_add, Finset.mul_sum, Real.exp_sum]
  exact congrArg (· * Real.exp (t * b))
    (Finset.prod_finset_coe (fun e => Real.exp (t * max 0 (w e))) S)

theorem exp_bound {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v) (t : ℝ) :
    Real.exp (t * u) ≤ 1 + Real.exp (t * v) := by
  rcases le_total 0 t with hp | hn
  · exact (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left huv hp)).trans
      (le_add_of_nonneg_left zero_le_one)
  · exact (Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg hn hu)).trans
      (le_add_of_nonneg_right (Real.exp_pos _).le)

variable {ι : Type} [Countable ι] [Nonempty ι] (paths : ι → Finset Edge)
  (toll : ι → ℝ) (htoll : ∀ i, 0 ≤ toll i)
include htoll

theorem integrable : Integrable (F paths toll) law := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact (fee_integrable (paths i) (toll i)).mono_nonneg
    (cost_measurable paths toll).aestronglyMeasurable
    (Filter.Eventually.of_forall (cost_nonneg paths toll htoll))
    (Filter.Eventually.of_forall fun w => cost_le paths toll htoll w i)

theorem exp_integrable {t : ℝ} (ht : t < 1) :
    Integrable (fun w => Real.exp (t * F paths toll w)) law := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ((integrable_const (μ := law) (1 : ℝ)).add
    (fee_exp_integrable (paths i) (toll i) ht)).mono_nonneg
    (measurable_const.mul (cost_measurable paths toll)).exp.aestronglyMeasurable
    (Filter.Eventually.of_forall fun _ => (Real.exp_pos _).le)
    (Filter.Eventually.of_forall fun w => exp_bound (cost_nonneg paths toll htoll w)
      (cost_le paths toll htoll w i) t)

end EdenGammaPaths
