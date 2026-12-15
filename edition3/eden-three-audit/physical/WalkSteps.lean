import EdenWalk

/-! Attainment and the closed threshold test in the original step coordinates.
The almost sure set works for all distances and real thresholds at once. -/
open MeasureTheory OAI OAI.PlanarFPP
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem step_line_minimum :
    ∀ᵐ w ∂EdenCommon.P, ∀ n : ℕ, ∃ j : ℤ, ∃ d : List Step,
      (0 : Vertex) + displacement d = ((n : ℤ), j) ∧ pathCost w 0 d = EdenCommon.L n w := by
  have hm : MeasurePreserving coordinates EdenCommon.P law := ⟨coordinates.measurable, law_map⟩
  filter_upwards [hm.quasiMeasurePreserving.ae line_minima] with w h
  intro n
  obtain ⟨j, p, _, hp, hj⟩ := h n
  obtain ⟨d, hd, val⟩ := companion_walk_steps w p
  exact ⟨j, d, hd, val.trans (hp.trans (hj.trans (line_eq n w)))⟩

theorem closed_crossing :
    ∀ᵐ w ∂EdenCommon.P, ∀ n : ℕ, ∀ a : ℝ, EdenCommon.L n w ≤ a ↔
      ∃ j : ℤ, ∃ d : List Step,
        (0 : Vertex) + displacement d = ((n : ℤ), j) ∧ pathCost w 0 d ≤ a := by
  have hm : MeasurePreserving coordinates EdenCommon.P law := ⟨coordinates.measurable, law_map⟩
  have pos : ∀ᵐ w ∂law, ∀ e, 0 < w e := CompanionFPP.all_edge_weights_positive
  filter_upwards [step_line_minimum, hm.quasiMeasurePreserving.ae pos] with w attain hw
  have nonneg (e : Edge) : 0 ≤ w e := by
    have hp : 0 < companionWeights w (companionEdge e) := hw (companionEdge e)
    rw [companionWeights_edge] at hp
    exact hp.le
  intro n a
  constructor
  · intro ha
    obtain ⟨j, d, hd, val⟩ := attain n
    exact ⟨j, d, hd, val.le.trans ha⟩
  · rintro ⟨j, d, hd, val⟩
    have lower (i : ℤ) : 0 ≤ EdenCommon.reach w ((n : ℤ), i) :=
      passageTime_nonneg w nonneg 0 _
    have le : EdenCommon.L n w ≤ EdenCommon.reach w ((n : ℤ), j) :=
      ciInf_le ⟨0, Set.forall_mem_range.mpr lower⟩ j
    exact le.trans ((passageTime_le_cost w nonneg 0 ((n : ℤ), j) d hd).trans val)

end EdenWalk
#check EdenWalk.step_line_minimum
#check EdenWalk.closed_crossing
#print axioms EdenWalk.step_line_minimum
#print axioms EdenWalk.closed_crossing
