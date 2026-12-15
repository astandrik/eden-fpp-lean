import MirrorMoments
import MirrorIndep
import MirrorLine

/-! Instantiate the distances and the height count at the intended values.
These statements contain no concentration or numerical assumptions. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory EdenAxis EdenGammaPaths EdenMirror
noncomputable section
namespace EdenMirrorAudit

theorem cuts (i j : Fin 1145001) (w : Edge → ℝ) :
    passageTime (fun e => max 0 (w e)) 0 (1000000,0) ≤
      L 499997 572500 i w + B 499997 572500 i w ∧
    B 499997 572500 i w ≤ C 499997 572500 i j w + R 499997 572500 j w := by
  have h := point_le_LB 499997 572500 i w
  rw [point, axis_scale] at h
  exact ⟨h, B_le_CR 499997 572500 i j w⟩

theorem exceptional (w : Edge → ℝ) (t : ℝ)
    (outside : ¬ ∃ x y : ℤ, 572500 ≤ |y| ∧ passageTime (fun e => max 0 (w e)) 0 (x,y) ≤ t) :
    min t (⨅ i, L 499997 572500 i w) =
      min t (⨅ y : ℤ, passageTime (fun e => max 0 (w e)) 0 (499997,y)) :=
  min_U_eq 499997 572500 w t outside

theorem fields (i j : Fin 1145001) :
    let μ := Measure.infinitePi (fun _ : Edge => expMeasure 1)
    let l := fun w k => L 499997 572500 k w
    let r := fun w k => R 499997 572500 k w
    IdentDistrib l r μ μ ∧ IndepFun l r μ ∧ IndepFun l (B 499997 572500 i) μ ∧
      IndepFun r (C 499997 572500 i j) μ :=
  ⟨ident_LR 499997 572500, indep_LR 499997 572500,
   indep_LB 499997 572500 i, indep_RC 499997 572500 i j⟩

end EdenMirrorAudit

#check EdenMirrorAudit.cuts
#check EdenMirrorAudit.exceptional
#check EdenMirrorAudit.fields
#print axioms EdenMirrorAudit.cuts
#print axioms EdenMirrorAudit.exceptional
#print axioms EdenMirrorAudit.fields
#print axioms EdenMirror.point_le
#print axioms EdenMirror.point_le_LB
#print axioms EdenMirror.B_le_CR
#print axioms EdenMirror.point_reflect
#print axioms EdenMirror.reflect_preserving
#print axioms EdenMirror.measurable_L
#print axioms EdenMirror.measurable_R
#print axioms EdenMirror.measurable_B
#print axioms EdenMirror.measurable_C
#print axioms EdenMirror.measurable_U
#print axioms EdenMirror.ident_LR
#print axioms EdenMirror.indep_LR
#print axioms EdenMirror.indep_LB
#print axioms EdenMirror.indep_RC
#print axioms EdenMirror.line_le_U
#print axioms EdenMirror.min_U_eq
#print axioms EdenMirror.L_moments
#print axioms EdenMirror.R_moments
#print axioms EdenMirror.C_moments
#print axioms EdenMirror.B_moments
#print axioms EdenMirror.U_moments
#print axioms EdenMirror.L_toll_moments
#print axioms EdenMirror.R_toll_moments
