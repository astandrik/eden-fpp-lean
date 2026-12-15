import T2Statement
import GammaStatic

/-! The numerical assertions have genuine finite expectations and measurable
events under the infinite product law. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem probability : IsProbabilityMeasure P :=
  exponentialProductLaw_environment.probability

theorem point_measurable : Measurable T :=
  measurable_passageTime (τ := fun e (w : Edge → ℝ) ↦ w e) measurable_pi_apply _ _

theorem line_measurable : Measurable L :=
  Measurable.iInf (fun j : ℤ ↦
    measurable_passageTime (τ := fun e (w : Edge → ℝ) ↦ w e) measurable_pi_apply 0 (1000000,j))

theorem point_integrable : Integrable T P :=
  (EdenGammaPaths.original_moments 0 (1000000,0)).integrable

theorem line_integrable : Integrable L P := by
  apply (EdenGammaPaths.line_moments 1000000).integrable.congr
  filter_upwards [EdenAxis.ae_weights] with w hw
  rw [EdenAxis.line,hw]
  rfl

theorem events (a b c : ℝ) :
    MeasurableSet {w | a ≤ L w ∧ L w ≤ b} ∧ MeasurableSet {w | a ≤ T w ∧ T w ≤ c} ∧
    MeasurableSet {w | (a ≤ L w ∧ L w ≤ b) ∧ (a ≤ T w ∧ T w ≤ c)} := by
  have l := line_measurable (measurableSet_Icc (a := a) (b := b))
  have p := point_measurable (measurableSet_Icc (a := a) (b := c))
  exact ⟨l,p,l.inter p⟩

theorem same_edge (v : Vertex) (d : Step) :
    d.reverse.edge (v + d.delta) = d.edge v := Step.edge_reverse v d

#print axioms EdenFiniteDistance.probability
#print axioms EdenFiniteDistance.point_integrable
#print axioms EdenFiniteDistance.line_integrable
#print axioms EdenFiniteDistance.events
#print axioms EdenFiniteDistance.same_edge

end EdenFiniteDistance
end

