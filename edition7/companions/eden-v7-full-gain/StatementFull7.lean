import FullGain7
open Box7

example : ∀ R : Int, (∃ x : Change,
    Valid seven x ∧ within R x ∧ 244709083731903178 ≤ 244709030338783178 + gain x) ↔
    1010792161688 ≤ R := Box7.Full.minimum

example : ∀ (R : Int) (x : Change), Valid seven x → within R x → gain revised ≤ gain x →
    within 1033631834952 revised ∧ 100000 * 1033631834952 < 102260 * R :=
  Box7.Full.cost_ratio

example : Valid seven Full.hit ∧ within 1010792161688 Full.hit ∧
    gain Full.hit = 53393120000 := Full.witness

example : seven = [contact0,contact1,contact2,contact3,contact4,contact5,contact6] := rfl

example (x : Change) : gain x =
    x.x1 + 2*x.x2 + 3*x.x3 + 4*x.x4 + 5*x.x5 + 6*x.x6 + 7*x.x7 + 8*x.x8 +
    x.x9 + 2*x.x10 + 3*x.x11 + 4*x.x12 := by
  simp [gain,evaluate,price]

#print axioms Box7.Full.minimum
#print axioms Box7.Full.both
#print axioms Box7.Full.cost_ratio
#print axioms Box7.actual
