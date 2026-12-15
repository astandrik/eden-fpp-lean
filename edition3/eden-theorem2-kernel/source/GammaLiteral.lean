import GammaStatic

/-! Literal checks against the original unit-rate product measure, axial endpoint
and path costs, without the abbreviations in the final conclusion. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory EdenGammaPaths
noncomputable section
namespace EdenGammaAudit

theorem third {ι : Type} [Nonempty ι] [Countable ι] (p : ι → Finset Edge) (b : ι → ℝ)
    (hb : ∀ i, 0 ≤ b i) {t : ℝ} (ht : t < 1) :
    let μ := Measure.infinitePi (fun _ : Edge => expMeasure 1)
    let f := fun w : Edge → ℝ => ⨅ i, (∑ e ∈ p i, max 0 (w e)) + b i
    Integrable f μ ∧ Integrable (fun w => Real.exp (t * f w)) μ ∧
    Real.log (∫ w, Real.exp (t * f w) ∂μ) ≤ -(∫ w, f w ∂μ) * Real.log (1-t) ∧
    (∫ w, Real.exp (t * f w) ∂μ) * (∫ w, Real.exp (-(t/(1-t)) * f w) ∂μ) ≤ 1 := by
  refine ⟨integrable p b hb, exp_integrable p b hb ht, ?_, moment_pair p b hb ht⟩
  rw [neg_mul, mul_comm, ← neg_mul]
  exact log_moment p b hb ht

theorem axial (n : ℕ) {t : ℝ} (ht : t < 1) :
    let μ := Measure.infinitePi (fun _ : Edge => expMeasure 1)
    let f := fun w : Edge → ℝ => passageTime w 0 (n,0)
    Integrable f μ ∧ Integrable (fun w => Real.exp (t * f w)) μ ∧
    Real.log (∫ w, Real.exp (t * f w) ∂μ) ≤ -Real.log (1-t) * ∫ w, f w ∂μ := by
  have h := original_moments 0 (n,0)
  exact ⟨h.integrable, h.exp_integrable ht, h.log_moment ht⟩

theorem static_pair {ι : Type} [Nonempty ι] [Countable ι] (S : ι → Set Edge)
    (x y : ι → Vertex) (b : ι → ℝ)
    (ha : ∀ i, ∃ ds, x i + displacement ds = y i ∧ ∀ e ∈ bonds (x i) ds, e ∈ S i)
    (hb : ∀ i, 0 ≤ b i) {s : ℝ} (hs : s < 1) :
    let μ := Measure.infinitePi (fun _ : Edge => expMeasure 1)
    let f := fun w : Edge → ℝ => ⨅ i,
      (⨅ ds : {d : List Step // x i + displacement d = y i ∧ ∀ e ∈ bonds (x i) d, e ∈ S i},
        pathCost (fun e => max 0 (w e)) (x i) ds.val) + b i
    (∫ w, Real.exp (s * f w) ∂μ) * (∫ w, Real.exp (-(s/(1-s)) * f w) ∂μ) ≤ 1 :=
  best_pair S x y b ha hb hs

end EdenGammaAudit

#check EdenGammaAudit.third
#check EdenGammaAudit.axial
#check EdenGammaAudit.static_pair
#print axioms EdenGammaAudit.third
#print axioms EdenGammaAudit.axial
#print axioms EdenGammaAudit.static_pair
#print axioms EdenGammaPaths.simplify_route
#print axioms EdenGammaPaths.clip_slice
#print axioms EdenGammaPaths.clip_pivotal
#print axioms EdenGammaPaths.finite_clip_moment
#print axioms EdenGammaPaths.lattice_clip_moment
#print axioms EdenGammaPaths.log_moment
#print axioms EdenGammaPaths.moment_pair
#print axioms EdenGammaPaths.best_moments
#print axioms EdenGammaPaths.original_moments
#print axioms EdenGammaPaths.point_moments
#print axioms EdenGammaPaths.line_moments
