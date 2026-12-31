import Radius7
open Box7

example : ∀ x : Change, Valid seven x → within 1000000000000 x →
    gain x ≤ 53359999572 := bounded_gain

example : ∃ x : Change, Valid seven x ∧ within 1000000000000 x ∧
    gain x = 53359999572 := attainable

example : ∀ R : Int, (∃ x : Change, Valid seven x ∧ within R x ∧
    (10 : Int)^24 < 4086485 * (244709030338783178 + gain x)) ↔ 1008067821833 ≤ R := radius

example (x : Change) : gain x =
    x.x1 + 2*x.x2 + 3*x.x3 + 4*x.x4 + 5*x.x5 + 6*x.x6 + 7*x.x7 + 8*x.x8 +
    x.x9 + 2*x.x10 + 3*x.x11 + 4*x.x12 := by
  simp [gain,evaluate,price]

example : seven = [contact0,contact1,contact2,contact3,contact4,contact5,contact6] := rfl

#print axioms Box7.radius
#print axioms Box7.bounded_gain
#print axioms Box7.attainable
