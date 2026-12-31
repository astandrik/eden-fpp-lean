import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table0 :
    rowEq (primitive (priceAt 4 5 8 32541 37193))
      (mul 1 contact0) = true := by decide +kernel

theorem value0 (x : Change) :
    priceAt 4 5 8 32541 37193 x = 1 * evaluate contact0 x :=
  response table0 x

#print axioms table0
#print axioms value0
end Port7
