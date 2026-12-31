import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table1 :
    rowEq (primitive (priceAt 12 10 6 35317 39385))
      (mul 1000000000000 contact1) = true := by decide +kernel

theorem value1 (x : Change) :
    priceAt 12 10 6 35317 39385 x = 1000000000000 * evaluate contact1 x :=
  response table1 x

#print axioms table1
#print axioms value1
end Port7
