import Final13
import TableBridge

open EdenInternal EdenAxis EdenLower OAI.PlanarFPP
noncomputable section
namespace EdenFinal

/-- The arithmetic checks and stochastic comparisons are inputs, not axioms. -/
theorem strict_of_scan
    (g f R : Tables) (C : Costs)
    (scan : Scan g R C) (sym : Mirror R)
    (geometry : ∀ n k : ℕ, ∃ d : ℕ,
      Physical (1 : ZMod (d+13)) g f R C ∧
      ∀ H, Realization (1 : ZMod (d+13)) n k H)
    (T : Counts Cells Starts13) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33)
    (bounds : ∀ s, 434953262 ≤ W (start13 s) - V s ∧ W (start13 s) - V s ≤ 434953314)
    (cmp : FiniteBlockComparison (strategy T)) :
    1153/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 := by
  exact strict_interval g (input_of_scan g f R C scan sym geometry) T V W sl bounds cmp

end EdenFinal
end

#check EdenFinal.strict_of_scan
#print axioms EdenFinal.strict_of_scan
