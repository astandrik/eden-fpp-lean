import AxisIndependent
import InMean
import EdenWalk

/-! Identify the unmodified physical time for every real field.
Only the limit argument uses the probability-one transfer to EdenAxis. -/
open MeasureTheory ProbabilityTheory Filter
open scoped Topology
noncomputable section
namespace IndependentAxis
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

theorem graph_eq : graph = OAI.CompanionFPP.lattice := rfl
theorem law_eq : law = EdenWalk.law := rfl
theorem probability : IsProbabilityMeasure law := EdenWalk.probability
theorem positive : ∀ᵐ w ∂law, ∀ e, 0 < w e :=
  OAI.CompanionFPP.all_edge_weights_positive

theorem cost_eq (w : Field) {x y : Site} (p : graph.Walk x y) :
    cost w p = OAI.CompanionFPP.pathCost (G := graph) w p := by
  induction p with
  | nil => rfl
  | cons h p ih =>
    rw [cost, OAI.CompanionFPP.pathCost_cons, ih, add_comm]
    exact congrArg (fun a => a + OAI.CompanionFPP.pathCost (G := graph) w p)
      (OAI.CompanionFPP.edgeCost_symm (G := graph) w h)

theorem passage_eq (n : ℕ) (w : Field) : passage n w = EdenWalk.point n w := by
  change sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) => cost w p) =
    sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) =>
      OAI.CompanionFPP.pathCost (G := graph) w p)
  exact congrArg (fun f : graph.Walk (0,0) ((n:ℤ),0) → ℝ => sInf (Set.range f))
    (funext fun p => cost_eq w p)

theorem attained :
    ∀ᵐ w ∂law, ∀ n : ℕ, ∃ p : graph.Walk (0,0) ((n:ℤ),0),
      p.IsPath ∧ cost w p = passage n w := by
  rw [law_eq]
  filter_upwards [EdenWalk.minima] with w hw
  intro n
  obtain ⟨p,hp,hc⟩ := hw ((n:ℤ),0)
  let q : graph.Walk (0,0) ((n:ℤ),0) := p
  exact ⟨q, hp, (cost_eq w q).trans (hc.trans (passage_eq n w).symm)⟩

theorem normalized (n : ℕ) : Integrable (fun w => passage n w / (n:ℝ)) law := by
  simp only [passage_eq]
  exact (EdenWalk.point_integrable n).div_const (n:ℝ)

theorem error_integrable (n : ℕ) (c : ℝ) :
    Integrable (fun w => |passage n w / (n:ℝ) - c|) law := by
  let _ : IsProbabilityMeasure law := probability
  exact ((normalized n).sub (integrable_const c)).abs

theorem limits :
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ => passage n w / (n:ℝ)) atTop (𝓝 EdenAxis.mu)) ∧
    (∀ n : ℕ, Integrable (fun w => passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ => ∫ w, |passage n w / (n:ℝ) - EdenAxis.mu| ∂law)
      atTop (𝓝 0) := by
  refine ⟨?_, normalized, ?_⟩
  · simp only [passage_eq]
    exact (EdenWalk.limit_iff _).mpr EdenShared.limit
  · simp only [passage_eq]
    change Tendsto (fun n : ℕ => ∫ w : EdenWalk.Field,
      |EdenWalk.point n w / (n:ℝ) - EdenAxis.mu| ∂EdenWalk.law) atTop (𝓝 0)
    simp only [EdenWalk.absolute]
    exact EdenShared.L1

theorem identify {c : ℝ} (h : ∀ᵐ w ∂law,
    Tendsto (fun n : ℕ => passage n w / (n:ℝ)) atTop (𝓝 c)) : c = EdenAxis.mu := by
  let _ : IsProbabilityMeasure law := probability
  obtain ⟨_,hu,hv⟩ := (h.and limits.1).exists
  exact tendsto_nhds_unique hu hv

theorem line_eq (n : ℕ) (w : Field) : line n w = EdenWalk.line n w := by
  unfold line EdenWalk.line EdenWalk.time
  refine iInf_congr (fun j => ?_)
  exact congrArg (fun f : graph.Walk (0,0) ((n:ℤ),j) → ℝ => sInf (Set.range f))
    (funext fun p => cost_eq w p)

theorem measurable_window (n : ℕ) (a b : ℝ) :
    MeasurableSet {w | a ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ b} := by
  simp only [line_eq,passage_eq]
  have h := EdenWalk.line_measurable n
  have m : Measurable (EdenWalk.point n) := OAI.CompanionFPP.measurable_passageTime _ _
  exact (measurableSet_le measurable_const h).inter
    ((measurableSet_le h m).inter (measurableSet_le m measurable_const))

theorem raw_mean (n : ℕ) :
    (∫ w, passage n w ∂law) = ∫ w, EdenAxis.point n w ∂EdenAxis.law := by
  simp only [passage_eq]
  exact (EdenWalk.mean n).trans (integral_congr_ae (EdenShared.rep n))

theorem pair (n : ℕ) (p : ℝ → ℝ → Prop) :
    law.real {w | p (line n w) (passage n w)} =
      EdenAxis.law.real {w | p (EdenAxis.line n w) (EdenAxis.point n w)} := by
  simp only [line_eq,passage_eq]
  refine (EdenWalk.pair n p).trans ?_
  unfold Measure.real
  apply congrArg ENNReal.toReal
  change EdenAxis.law {w | p (EdenCommon.L n w) (EdenCommon.T n w)} = _
  apply measure_congr
  filter_upwards [EdenAxis.ae_weights] with w hw
  change p (EdenCommon.L n w) (EdenCommon.T n w) =
    p (EdenAxis.line n w) (EdenAxis.point n w)
  rw [EdenAxis.point,EdenAxis.line,EdenAxis.axis_scale,hw]
  rfl

end IndependentAxis
end

#print axioms IndependentAxis.graph_eq
#print axioms IndependentAxis.law_eq
#print axioms IndependentAxis.probability
#print axioms IndependentAxis.positive
#print axioms IndependentAxis.cost_eq
#print axioms IndependentAxis.passage_eq
#print axioms IndependentAxis.attained
#print axioms IndependentAxis.normalized
#print axioms IndependentAxis.error_integrable
#print axioms IndependentAxis.limits
#print axioms IndependentAxis.identify
#print axioms IndependentAxis.line_eq
#print axioms IndependentAxis.measurable_window
#print axioms IndependentAxis.raw_mean
#print axioms IndependentAxis.pair
