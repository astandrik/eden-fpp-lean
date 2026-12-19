import W6BitsGoal

/- This control is separate from the proof of the universal comparison.
   The first packet needs sheet 8 at height 4. The second needs no sheet. -/
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Negative
open Serial1184.Signed1184.Layout
def forced (v k e : Nat) : Bool :=
  Aligned1184.aligned (Fast1184.packet 3 0 v) (Fast1184.center 3) (matrixOf k) 3 e

theorem wrong_table :
    forced 0 171 3 = false ∧
    forced 0 8 3 = false ∧
    forced 0 8 5 = false ∧
    forced 5 8 4 = false := by
  decide +kernel

#check wrong_table
#print axioms Serial1184.Negative.wrong_table
end Serial1184.Negative
