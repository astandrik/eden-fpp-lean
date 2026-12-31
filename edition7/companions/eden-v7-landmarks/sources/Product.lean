import Edge
import Mathlib.Probability.Moments.MGFAnalytic
open MeasureTheory ProbabilityTheory Set Real Filter Topology
open AhlbergHoffman.Strict.Improvement
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open scoped ENNReal
noncomputable section
namespace EdenTensor
variable {E : Type} [Fintype E] [DecidableEq E]

/-- Law of an independent unit-rate weight for each coordinate. -/
def law (E : Type) [Fintype E] : Measure (E → ℝ) :=
  Measure.pi (fun _ : E => rho)

instance : IsProbabilityMeasure (law E) := by
  unfold law
  infer_instance

/-- Refreshing one coordinate by an independent sample preserves the product law. -/
theorem refresh (e : E) :
    MeasurePreserving (fun z : (E → ℝ) × ℝ => Function.update z.1 e z.2)
      ((law E).prod rho) (law E) := by
  refine ⟨measurable_update', ?_⟩
  apply Eq.symm
  apply Measure.pi_eq
  intro s hs
  rw [Measure.map_apply measurable_update' (.univ_pi hs)]
  have heq : (fun z : (E → ℝ) × ℝ => Function.update z.1 e z.2) ⁻¹' (Set.univ.pi s) =
      Set.univ.pi (Function.update s e Set.univ) ×ˢ s e := by
    ext z
    simp only [Set.mem_preimage,Set.mem_prod,Set.mem_univ_pi]
    constructor
    · intro h
      constructor
      · intro i
        by_cases hi : i=e
        · subst i; simp
        · simpa only [Function.update_of_ne hi] using h i
      · simpa only [Function.update_self] using h e
    · rintro ⟨h,h'⟩ i
      by_cases hi : i=e
      · subst i; simpa using h'
      · simpa only [Function.update_of_ne hi] using h i
  rw [heq,Measure.prod_prod]
  unfold law
  rw [Measure.pi_pi,← Finset.prod_erase_mul _ _ (a:=e) (by simp),
      ← Finset.prod_erase_mul _ (fun j => rho (s j)) (a:=e) (by simp)]
  simp only [Function.update_self,measure_univ,mul_one]
  congr 1
  apply Finset.prod_congr rfl
  intro i hi
  rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)]

lemma refresh_integral (e : E) {f : (E → ℝ) → ℝ} (hf : BM f) :
    (∫ w, ∫ y, f (Function.update w e y) ∂rho ∂law E) = ∫ w, f w ∂law E := by
  let k := fun z : (E → ℝ) × ℝ => Function.update z.1 e z.2
  have hr := refresh e
  have hi := hr.integrable_comp_of_integrable (hf.integrable (law E))
  calc
    _ = ∫ z, f (k z) ∂(law E).prod rho := by
      exact (integral_prod (f ∘ k) hi).symm
    _ = ∫ w, f w ∂Measure.map k ((law E).prod rho) :=
      (integral_map hr.measurable.aemeasurable hf.1.aestronglyMeasurable).symm
    _ = _ := by rw [show Measure.map k ((law E).prod rho) = law E from hr.map_eq]

/-- At the cutoff all unbounded configurations are capped uniformly. -/
def credit (Y : (E → ℝ) → ℝ) (N : ℝ) (e : E) (w : E → ℝ) :=
  if Y w < Y (Function.update w e N) then base N (w e) else 0

def Slice (Y : (E → ℝ) → ℝ) (N : ℝ) : Prop :=
  ∀ (w : E → ℝ) (e : E), ∃ c a : ℝ, 0 ≤ a ∧ a ≤ N ∧
   ∀ y, Y (Function.update w e y) = c+base a y

omit [Fintype E] in
lemma credit_bm {Y : (E → ℝ) → ℝ} {N : ℝ} (m : Measurable Y) (hN : 0 ≤ N) (e : E) :
    BM (credit Y N e) := by
  have meas : Measurable (fun w : E → ℝ => Function.update w e N) :=
    measurable_update'.comp (measurable_id.prodMk measurable_const)
  apply BM.of_bounds (a:=0) (b:=N)
  · unfold credit
    exact Measurable.ite (measurableSet_lt m (m.comp meas)) (by unfold base; fun_prop) measurable_const
  intro w
  unfold credit base
  split
  · exact ⟨le_min (le_max_right _ _) hN,min_le_right _ _⟩
  · exact ⟨le_rfl,hN⟩

omit [Fintype E] in
lemma coord_bound {Y : (E → ℝ) → ℝ} {N t : ℝ}
    (cut : Slice Y N) (ht : t < 1) (e : E) (w : E → ℝ) :
    coordEnt (fun _ => rho) (fun u => exp (t*Y u)) e w ≤
      coef t * ∫ y, credit Y N e (Function.update w e y) *
        exp (t*Y (Function.update w e y)) ∂rho := by
  obtain ⟨c,a,ha,ha',h⟩:=cut w e
  have hn : base a N=a := by
    unfold base
    exact min_eq_right (ha'.trans (le_max_left _ _))
  have crit (y : ℝ) :
      credit Y N e (Function.update w e y) = if max y 0 < a then max y 0 else 0 := by
    unfold credit
    rw [Function.update_idem,Function.update_self,h,h,hn]
    simp only [add_lt_add_iff_left,base,min_lt_iff,lt_self_iff_false,or_false]
    split
    · exact min_eq_left (by order)
    · rfl
  unfold coordEnt
  simp_rw [h,crit]
  exact single_edge c a t ha ht

theorem capped_entropy {Y : (E → ℝ) → ℝ} {N t : ℝ}
    (hN : 0 ≤ N) (hm : Measurable Y) (bounds : ∀ w, 0 ≤ Y w ∧ Y w ≤ N)
    (cut : Slice Y N) (piv : ∀ w, ∑ e, credit Y N e w ≤ Y w) (ht : t < 1) :
    ent (law E) (fun w => exp (t*Y w)) ≤
      coef t * ∫ w, Y w * exp (t*Y w) ∂law E := by
  let Z := fun w => exp (t*Y w)
  let a := exp (min 0 (t*N))
  let b := exp (max 0 (t*N))
  have hi : BM Y := BM.of_bounds hm bounds
  have hz : BM Z := expBM hi t
  have ha : 0 < a := exp_pos _
  have tight (w : E → ℝ) : a ≤ Z w ∧ Z w ≤ b := by
    rcases le_total 0 t with hp|hn
    · exact ⟨Real.exp_le_exp.mpr ((min_le_left _ _).trans (mul_nonneg hp (bounds w).1)),
        Real.exp_le_exp.mpr ((mul_le_mul_of_nonneg_left (bounds w).2 hp).trans (le_max_right _ _))⟩
    · exact ⟨Real.exp_le_exp.mpr ((min_le_right _ _).trans (mul_le_mul_of_nonpos_left (bounds w).2 hn)),
        Real.exp_le_exp.mpr ((mul_nonpos_of_nonpos_of_nonneg hn (bounds w).1).trans (le_max_left _ _))⟩
  let g := fun e w => credit Y N e w * Z w
  have hg (e : E) : BM (g e) := (credit_bm hm hN e).mul hz
  have local_ent (e : E) :
      (∫ w, coordEnt (fun _ => rho) Z e w ∂law E) ≤ coef t * ∫ w, g e w ∂law E := by
    rw [← refresh_integral e (hg e), ← integral_const_mul]
    refine integral_mono ?_ ?_ (coord_bound cut ht e)
    · exact (hz.coordEnt ha (fun w => (tight w).1) e).integrable _
    · have hcomp : BM (fun z : (E → ℝ) × ℝ => g e (Function.update z.1 e z.2)) :=
        (hg e).comp measurable_update'
      exact ((BM.const (coef t)).mul (hcomp.integral_right rho)).integrable _
  calc
    _ ≤ ∑ e : E, ∫ w, coordEnt (fun _ => rho) Z e w ∂law E :=
      entropy_tensorization E (fun _ => rho) Z hz.1 a b ha tight
    _ ≤ ∑ e : E, coef t * ∫ w, g e w ∂law E := Finset.sum_le_sum (fun e _ => local_ent e)
    _ = coef t * ∫ w, ∑ e, g e w ∂law E := by
      rw [← Finset.mul_sum, integral_finsetSum _ (fun e _ => (hg e).integrable _)]
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_left _ (coef_pos ht)
      refine integral_mono (integrable_finsetSum _ (fun e _ => (hg e).integrable _))
        ((hi.mul hz).integrable _) (fun w => ?_)
      change (∑ e, credit Y N e w * Z w) ≤ Y w * Z w
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (piv w) (ha.le.trans (tight w).1)

theorem capped_moment {Y : (E → ℝ) → ℝ} {N t : ℝ}
    (hN : 0 ≤ N) (hm : Measurable Y) (bounds : ∀ w, 0 ≤ Y w ∧ Y w ≤ N)
    (cut : Slice Y N) (piv : ∀ w, ∑ e, credit Y N e w ≤ Y w) (ht : t < 1) :
    log (∫ w, exp (t*Y w) ∂law E) ≤ -log (1-t) * ∫ w, Y w ∂law E := by
  have hi : BM Y := BM.of_bounds hm bounds
  have int (s : ℝ) : Integrable (fun w => exp (s * Y w)) (law E) :=
    (expBM hi s).integrable _
  have inside (s : ℝ) : s ∈ interior (integrableExpSet Y (law E)) :=
    mem_interior_iff_mem_nhds.mpr <| Filter.mem_of_superset Filter.univ_mem (fun z _ => int z)
  have diff s (_ : s < 1) : HasDerivAt (cgf Y (law E)) (deriv (cgf Y (law E)) s) s :=
    (analyticAt_cgf (inside s)).differentiableAt.hasDerivAt
  have hEnt (s : ℝ) (hs : s < 1) : s*deriv (cgf Y (law E)) s - cgf Y (law E) s ≤
      (s+(1-s)*log (1-s))*deriv (cgf Y (law E)) s := by
    have H := capped_entropy hN hm bounds cut piv hs
    have pos := mgf_pos (int s)
    rw [deriv_cgf (inside s)]
    apply (mul_le_mul_iff_left₀ pos).mp
    rw [sub_mul,mul_assoc,div_mul_cancel₀ _ pos.ne',mul_assoc,div_mul_cancel₀ _ pos.ne']
    unfold ent coef at H
    simp_rw [Real.log_exp, mul_left_comm _ s, mul_comm (exp (s*Y _)) (Y _)] at H
    rw [integral_const_mul] at H
    unfold cgf mgf
    rw [mul_comm (log _)]
    exact H
  have H := EdenGamma.moment_from_entropy (cgf Y (law E)) (deriv (cgf Y (law E))) cgf_zero diff hEnt t ht
  rw [deriv_cgf_zero (inside 0)] at H
  simpa [Measure.real, cgf, mgf] using H

end EdenTensor
end

