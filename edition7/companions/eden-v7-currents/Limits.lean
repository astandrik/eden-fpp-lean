import TrialThree
import TrialFour

/-! Literal target checks. Inputs are the displayed necessary conditions.
No probability hypothesis or claim of feasibility for a full witness occurs. -/
namespace CurrentTests
set_option autoImplicit false
set_option maxRecDepth 30000

theorem required (k : Int) :
    (10^7 * 10^17 ≤ 4086485 * (244709030338783178 + k)) ↔
      53384759182 ≤ k := by omega

theorem three :
    (∃ x y z : Int, TrialThree.feasible x y z ∧ x + 2*y + 4*z = 42490472687) ∧
      ∀ x y z : Int, TrialThree.feasible x y z → x + 2*y + 4*z ≤ 42490472687 :=
  TrialThree.maximum

theorem fourth :
    (∃ j x y z t, TrialFour.allowed j ∧ TrialFour.feasible j x y z t ∧
      TrialFour.gain j x y z t = 50223535814) ∧
    ∀ j x y z t, TrialFour.allowed j → TrialFour.feasible j x y z t →
      TrialFour.gain j x y z t ≤ 50223535814 :=
  TrialFour.maximum

theorem shortfall (j : Nat) (x y z t : Int)
    (h : j=3 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12)
    (q : TrialFour.feasible j x y z t) :
    3161223368 ≤ 53384759182 - (x + 2*y + 4*z + TrialFour.bonus j*t) := by
  have le := fourth.2 j x y z t h q
  unfold TrialFour.gain at le
  omega

theorem other_integer_optimum :
    TrialThree.feasible (-25850482845) 16439549248 8865464259 ∧
      (-25850482845:Int) + 2*16439549248 + 4*8865464259 = 42490472687 := by
  unfold TrialThree.feasible
  decide +kernel

end CurrentTests
#check CurrentTests.required
#check CurrentTests.shortfall
#print axioms CurrentTests.required
#print axioms CurrentTests.three
#print axioms CurrentTests.fourth
#print axioms CurrentTests.shortfall
#print axioms CurrentTests.other_integer_optimum
