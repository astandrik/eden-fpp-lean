import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table2 :
    rowEq (primitive (priceAt 0 0 0 38059 38059))
      (mul 2 contact2) = true := by decide +kernel

theorem value2 (x : Change) :
    priceAt 0 0 0 38059 38059 x = 2 * evaluate contact2 x :=
  response table2 x

#print axioms table2
#print axioms value2
end Port7
