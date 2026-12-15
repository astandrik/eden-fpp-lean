import StaticBounds

/-! Convex mixing of log-moment bounds. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


structure Budget (X : Sample → ℝ) (Q : ℝ) : Prop where
  meas : Measurable X
  int : Integrable (fun w ↦ exp (X w)) law
  bound : (∫ w, exp (X w) ∂law) ≤ exp Q

namespace Budget
variable {X Y : Sample → ℝ} {a b q : ℝ}

theorem prob (hb : Budget X a) (A : Set Sample) (sub : ∀ w ∈ A, q ≤ X w) :
    law.real A ≤ exp (a-q) := by
  have cmp : A ⊆ {w | exp q ≤ exp (X w)} := fun w hw ↦ exp_le_exp.mpr (sub w hw)
  refine (measureReal_mono cmp).trans ?_
  rw [exp_sub, le_div_iff₀ (exp_pos _), mul_comm]
  exact (mul_meas_ge_le_integral_of_nonneg
    (Eventually.of_forall fun _ ↦ (exp_pos _).le) hb.int _).trans hb.bound

theorem norm_int (hx : Budget X a) : Integrable (fun w ↦ exp (X w-a)) law := by
  simp_rw [exp_sub]
  exact hx.int.div_const _

theorem norm_bound (hx : Budget X a) : (∫ w, exp (X w-a) ∂law) ≤ 1 := by
  simp_rw [exp_sub]
  rw [integral_div, div_le_one (exp_pos _)]
  exact hx.bound

theorem add (hx : Budget X a) (hy : Budget Y b) (hi : IndepFun X Y law) :
    Budget (fun w ↦ X w + Y w) (a+b) := by
  have p : IndepFun (fun w ↦ exp (X w)) (fun w ↦ exp (Y w)) law :=
    hi.comp measurable_exp measurable_exp
  refine ⟨hx.meas.add hy.meas,?_,?_⟩
  · simp_rw [exp_add]
    exact p.integrable_mul hx.int hy.int
  simp_rw [exp_add]
  rw [p.integral_fun_mul_eq_mul_integral hx.int.aestronglyMeasurable hy.int.aestronglyMeasurable]
  exact mul_le_mul hx.bound hy.bound (integral_nonneg (fun _ ↦ (exp_pos _).le)) (exp_pos _).le

theorem congr (hx : Budget X a) (h : ∀ w, Y w = X w) (he : b = a) : Budget Y b := by
  rwa [funext h,he]

theorem reflect_input (hx : Budget X a) {f : Sample → Sample}
    (hf : MeasurePreserving f law law) : Budget (fun w ↦ X (f w)) a := by
  refine ⟨hx.meas.comp hf.measurable,hf.integrable_comp_of_integrable hx.int,?_⟩
  have eq := integral_map (φ := f) (μ := law) (f := fun w ↦ exp (X w))
    hf.measurable.aemeasurable (hx.meas.exp.aestronglyMeasurable)
  rw [hf.map_eq] at eq
  exact eq.symm.le.trans hx.bound

theorem mix (hx : Budget X a) (hy : Budget Y b) {r s : ℝ}
    (hr : 0 ≤ r) (hs : 0 ≤ s) (one : r+s = 1) :
    Budget (fun w ↦ r*X w + s*Y w) (r*a+s*b) := by
  have hm : Measurable (fun w ↦ r*X w + s*Y w) :=
    (measurable_const.mul hx.meas).add (measurable_const.mul hy.meas)
  let V (w : Sample) := exp (r*X w + s*Y w)
  let W (w : Sample) := r*exp (X w-a)+s*exp (Y w-b)
  have hi : Integrable W law := (hx.norm_int.const_mul r).add (hy.norm_int.const_mul s)
  have le (w : Sample) : V w ≤ exp (r*a+s*b)*W w := by
    have h := convexOn_exp.2 (mem_univ (X w-a)) (mem_univ (Y w-b)) hr hs one
    simp only [smul_eq_mul] at h
    apply le_trans _ (mul_le_mul_of_nonneg_left h (exp_pos (r*a+s*b)).le)
    unfold V
    rw [← exp_add]
    exact le_of_eq (congrArg exp (by ring))
  have pos (w) : 0 ≤ V w := (exp_pos _).le
  have bound := hi.const_mul (exp (r*a+s*b))
  refine ⟨hm, bound.mono' hm.exp.aestronglyMeasurable ?_,?_⟩
  · filter_upwards with w
    exact (Real.norm_of_nonneg (pos w)).le.trans (le w)
  refine (integral_mono_of_nonneg (Eventually.of_forall pos) bound
      (Eventually.of_forall le)).trans ?_
  rw [integral_const_mul]
  apply mul_le_of_le_one_right (exp_pos _).le
  unfold W
  rw [integral_add (hx.norm_int.const_mul _) (hy.norm_int.const_mul _),
    integral_const_mul,integral_const_mul]
  exact (add_le_add (mul_le_of_le_one_right hr hx.norm_bound)
    (mul_le_of_le_one_right hs hy.norm_bound)).trans one.le

end Budget
#print axioms EdenT2.Budget.mix

end EdenT2
end

