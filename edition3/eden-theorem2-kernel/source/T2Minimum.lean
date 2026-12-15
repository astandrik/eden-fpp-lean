import T2Law

/-! Independent model audit. The original walk infima for fixed endpoints
are attained almost surely, simultaneously for every endpoint. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
noncomputable section
namespace EdenT2Review
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem original_environment :
    ExponentialEnvironment EdenFiniteDistance.P (fun e w ↦ w e) :=
  exponentialProductLaw_environment

theorem minimum :
    ∀ᵐ w ∂EdenFiniteDistance.P, ∀ q : Vertex, ∃ d : List Step,
      (0 : Vertex) + displacement d = q ∧ pathCost w 0 d = passageTime w 0 q := by
  have hm : MeasurePreserving companionWeights EdenFiniteDistance.P
      OAI.CompanionFPP.environmentLaw :=
    ⟨measurable_companionWeights exponentialProductLaw_environment.measurable,
     exponentialProductLaw_environment.companionLaw⟩
  filter_upwards [hm.quasiMeasurePreserving.ae OAI.CompanionFPP.geodesics_exist] with w h
  intro q
  obtain ⟨p, _, hp⟩ := h 0 q
  obtain ⟨d, he, hd⟩ := companion_walk_steps w p
  exact ⟨d, he, hd.trans (hp.trans (companion_passageTime_eq w 0 q))⟩

end EdenT2Review
end

#print axioms EdenT2Review.original_environment
#print axioms EdenT2Review.minimum
