import Anytime7

/-! A distance chosen after observing the full edge field.
The event is measurable and the bound is unconditional. -/
noncomputable section
namespace V7Anytime
open IndependentAxis MeasureTheory
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 24000

def Selected (N : IndependentAxis.Field → ℕ) (a b : ℕ → ℝ) :=
  {w | a (N w) ≤ line (N w) w ∧ line (N w) w ≤ passage (N w) w ∧
          passage (N w) w ≤ b (N w)}

theorem measurable_selected {N : IndependentAxis.Field → ℕ} (hN : Measurable N)
    (a b : ℕ → ℝ) : MeasurableSet (Selected N a b) := by
  have h : Selected N a b =
      ⋃ n : ℕ, {w | N w = n} ∩ {w | a n ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ b n} := by
    ext w
    simp [Selected]
  rw [h]
  refine MeasurableSet.iUnion fun n ↦ MeasurableSet.inter ?_ (measurable_window _ _ _)
  exact hN (measurableSet_singleton n)

theorem data_dependent (lo : lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upperRate)
    (N : IndependentAxis.Field → ℕ) (hs : Measurable N) (hp : ∀ w, 0<N w)
    (a b : ℕ → ℝ) (rates : ∀ n, 0<n → Bounds n (a n) (b n)) :
    MeasurableSet (Selected N a b) ∧
    1-δ ≤ law.real (Selected N a b) := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  refine ⟨measurable_selected hs a b,(simultaneous lo hi).trans (measureReal_mono ?_)⟩
  intro w hw
  have bracket := rates (N w) (hp w)
  obtain ⟨x,y,z⟩ := hw (N w) (hp w)
  exact ⟨bracket.1.trans x,y,z.trans bracket.2⟩

end V7Anytime
#check V7Anytime.data_dependent
#print axioms V7Anytime.measurable_selected
#print axioms V7Anytime.data_dependent
