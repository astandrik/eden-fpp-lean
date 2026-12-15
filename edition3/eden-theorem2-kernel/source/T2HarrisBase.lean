import Mathlib

/-!
Harris' product inequality for bounded observables, via the one-coordinate
covariance inequality and Fubini. No association assumption on a joint law
is needed for the final product theorem.
-/
open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal Topology

namespace EdenTails.Harris
set_option autoImplicit false
set_option maxHeartbeats 1500000

section General
variable {A B : Type} [MeasurableSpace A] [MeasurableSpace B] [Preorder A] [Preorder B]
  {μ : Measure A} {ν : Measure B} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]

structure Test (f : A → ℝ) : Prop where
  meas : Measurable f
  mono : Monotone f
  bounds : ∀ a, f a ∈ Icc (0:ℝ) 1

def Associated (μ : Measure A) : Prop :=
  ∀ f g : A → ℝ, Test f → Test g →
    (∫ x, f x ∂μ) * (∫ x, g x ∂μ) ≤ ∫ x, f x * g x ∂μ

theorem Test.integrable {f : A → ℝ} (hf : Test f) (μ : Measure A) [IsProbabilityMeasure μ] :
    Integrable f μ := by
  refine (integrable_const (1:ℝ)).mono' hf.meas.aestronglyMeasurable (ae_of_all _ ?_)
  intro x
  simpa only [Real.norm_eq_abs,abs_of_nonneg (hf.bounds x).1] using (hf.bounds x).2

theorem Test.mul {f g : A → ℝ} (hf : Test f) (hg : Test g) :
    Test (fun a ↦ f a * g a) := by
  refine ⟨hf.meas.mul hg.meas,?_,?_⟩
  · intro a b hab
    exact mul_le_mul (hf.mono hab) (hg.mono hab) (hg.bounds a).1 (hf.bounds b).1
  intro a
  exact ⟨mul_nonneg (hf.bounds a).1 (hg.bounds a).1,
    mul_le_one₀ (hf.bounds a).2 (hg.bounds a).1 (hg.bounds a).2⟩

theorem Test.pull {f : A → ℝ} (hf : Test f) {j : B → A} (jm : Measurable j)
    (jo : Monotone j) : Test (fun b ↦ f (j b)) :=
  ⟨hf.meas.comp jm,hf.mono.comp jo,fun b ↦ hf.bounds (j b)⟩

theorem Test.sectionAt {f : A × B → ℝ} (hf : Test f) (a : A) :
    Test (fun b ↦ f (a,b)) :=
  hf.pull (measurable_const.prodMk measurable_id) (fun _ _ h ↦ ⟨le_rfl,h⟩)

theorem Test.avg {f : A × B → ℝ} (hf : Test f) (ν : Measure B) [IsProbabilityMeasure ν] :
    Test (fun a ↦ ∫ b, f (a,b) ∂ν) := by
  refine ⟨hf.meas.stronglyMeasurable.integral_prod_right'.measurable,?_,?_⟩
  · intro a a' h
    exact integral_mono ((hf.sectionAt a).integrable ν) ((hf.sectionAt a').integrable ν)
      (fun b ↦ hf.mono (show (a,b) ≤ (a',b) from ⟨h,le_rfl⟩))
  intro a
  refine ⟨integral_nonneg (fun b ↦ (hf.bounds (a,b)).1),?_⟩
  have h := integral_mono ((hf.sectionAt a).integrable ν) (integrable_const (1:ℝ))
    (fun b ↦ (hf.bounds (a,b)).2)
  simpa using h

/-- Integrate the nonnegative product of the two differences twice. -/
theorem one_coordinate (ρ : Measure ℝ) [IsProbabilityMeasure ρ] : Associated ρ := by
  intro f g hf hg
  have fi := hf.integrable ρ
  have gi := hg.integrable ρ
  have pi := (hf.mul hg).integrable ρ
  have inner (x : ℝ) :
      f x * (∫ y, g y ∂ρ) + g x * (∫ y, f y ∂ρ) ≤
      f x * g x + ∫ y, f y*g y ∂ρ := by
    have comp (y : ℝ) : f x * g y + g x * f y ≤ f x*g x + f y*g y := by
      rcases le_total x y with h|h
      · nlinarith only [mul_nonneg (sub_nonneg.mpr (hf.mono h)) (sub_nonneg.mpr (hg.mono h))]
      · nlinarith only [mul_nonneg (sub_nonneg.mpr (hf.mono h)) (sub_nonneg.mpr (hg.mono h))]
    have h := integral_mono ((gi.const_mul (f x)).add (fi.const_mul (g x)))
      ((integrable_const (f x*g x)).add pi) comp
    simp only [Pi.add_apply] at h
    rw [integral_add (gi.const_mul _) (fi.const_mul _),integral_const_mul,
        integral_const_mul,integral_add (integrable_const _) pi] at h
    simpa using h
  have h := integral_mono ((fi.mul_const (∫ y, g y ∂ρ)).add (gi.mul_const (∫ y, f y ∂ρ)))
    (pi.add (integrable_const (∫ y, f y*g y ∂ρ))) inner
  simp only [Pi.add_apply] at h
  rw [integral_add (fi.mul_const _) (gi.mul_const _),integral_mul_const,integral_mul_const,
      integral_add pi (integrable_const _)] at h
  simp only [integral_const,probReal_univ,one_smul] at h
  linarith only [h]

theorem Associated.prod (hu : Associated μ) (hv : Associated ν) : Associated (μ.prod ν) := by
  intro f g hf hg
  rw [integral_prod f (hf.integrable _),integral_prod g (hg.integrable _),
      integral_prod _ ((hf.mul hg).integrable _)]
  have a := hf.avg ν
  have b := hg.avg ν
  refine (hu _ _ a b).trans (integral_mono ((a.mul b).integrable μ)
    (((hf.mul hg).avg ν).integrable μ) ?_)
  intro x
  exact hv _ _ (hf.sectionAt x) (hg.sectionAt x)

omit [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] in
theorem Associated.transport (hu : Associated μ) {j : A ≃ᵐ B}
    (pres : MeasurePreserving j μ ν) (mono : Monotone j) : Associated ν := by
  intro f g hf hg
  rw [← pres.integral_comp' f,← pres.integral_comp' g,
    ← pres.integral_comp' (fun y ↦ f y * g y)]
  exact hu _ _ (hf.pull pres.measurable mono) (hg.pull pres.measurable mono)

end General

theorem fin_product {n : ℕ} (μ : Fin n → Measure ℝ) [∀ i, IsProbabilityMeasure (μ i)] :
    Associated (Measure.pi μ) := by
  induction n with
  | zero =>
    intro f g _ _
    have c (h : (Fin 0 → ℝ) → ℝ) : h = fun _ ↦ h (fun _ ↦ 0) := by
      funext a
      exact congrArg h (Subsingleton.elim _ _)
    rw [c f,c g]
    simp
  | succ n ih =>
    have e := (measurePreserving_piFinSuccAbove (α:=fun _ ↦ ℝ) μ 0).symm
    refine ((one_coordinate (μ 0)).prod (ih (fun i ↦ μ ((0 : Fin (n+1)).succAbove i)))).transport e ?_
    intro x y le
    simp only [MeasurableEquiv.piFinSuccAbove_symm_apply,Fin.insertNthEquiv,
      Equiv.coe_fn_mk,Fin.insertNth_zero]
    exact Fin.cons_le_cons.mpr ⟨le.1,le.2⟩

theorem finite_product {ι : Type} [Fintype ι] (μ : ι → Measure ℝ)
    [∀ i, IsProbabilityMeasure (μ i)] : Associated (Measure.pi μ) := by
  let e := (Fintype.equivFin ι).symm
  have mp := measurePreserving_piCongrLeft (α:=fun _ ↦ ℝ) μ e
  refine (fin_product (fun i ↦ μ (e i))).transport mp ?_
  intro x y h i
  obtain ⟨k,rfl⟩ := e.surjective i
  simpa only [MeasurableEquiv.piCongrLeft_apply_apply] using h k

end EdenTails.Harris

#print axioms EdenTails.Harris.finite_product
