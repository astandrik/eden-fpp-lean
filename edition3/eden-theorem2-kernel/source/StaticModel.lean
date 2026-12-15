import StaticBounds
import MirrorMoments
import MirrorIndep
import StripExpected

/-! Binding the analytic inequalities to one static square lattice. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


theorem actual_bridge (m H : ℕ) :
    Bridge H (fun w i ↦ L m H i w) (fun w i ↦ R m H i w)
      (point (2*m+6)) (B m H) (C m H) 7 (5144/10000) := by
  exact ⟨measurable_L m H,measurable_R m H,(fun w i ↦ L_nonneg m H i w),
    (fun w i ↦ R_nonneg m H i w),ident_LR m H,indep_LB m H,indep_RC m H,
    point_le_LB m H,B_le_CR m H,point_moments _,B_moments m H,C_moments m H,
    EdenStrip.expected m H,by norm_num⟩

theorem point_meas (n : ℕ) : Measurable (point n) :=
  OAI.PlanarFPP.measurable_passageTime (τ := fun e w ↦ weights w e)
    (fun e ↦ measurable_const.max (measurable_pi_apply e)) _ _

theorem U_meas (m H : ℕ) : Measurable (U m H) :=
  least_meas.comp (measurable_L m H)

theorem U_indep (m H : ℕ) {η cutoff : ℝ} :
    IndepFun (fun w ↦ η*min cutoff (U m H w))
      (fun w ↦ η*min cutoff (U m H (reflect (2*m+6) w))) law := by
  have hm : Measurable (fun x : I H → ℝ ↦ η*min cutoff (least x)) :=
    measurable_const.mul (measurable_const.min least_meas)
  exact (indep_LR m H).comp hm hm


theorem point_lower (m H : ℕ) {z : ℝ} (hz : 0 ≤ z) :
    exp (-z*7) * ((∫ w, exp (-z*U m H w) ∂law)^2 / (1 + H*(z*(5144/10000)))) ≤
      ∫ w, exp (-z*point (2*m+6) w) ∂law :=
  (actual_bridge m H).negative hz

theorem weighted_upper (m H : ℕ) {s t : ℝ} (hs : 0 ≤ s)
    (h1 : s < 1) (link : t = s/(1-s)) :
    (∫ w, exp (s*point (2*m+6) w-(s+t)*U m H w) ∂law) ≤
      exp (t*7)*(1 + H*(t*(5144/10000))) :=
  (actual_bridge m H).positive hs h1 link

#print axioms EdenT2.actual_bridge
#print axioms EdenT2.point_lower
#print axioms EdenT2.weighted_upper

end EdenT2
end

