import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table4 :
    rowEq (primitive (priceAt 14 2 0 66498 45508))
      (mul 100000000000000000000000000000000000000000 contact4) = true := by decide +kernel

theorem value4 (x : Change) :
    priceAt 14 2 0 66498 45508 x = 100000000000000000000000000000000000000000 * evaluate contact4 x :=
  response table4 x

#print axioms table4
#print axioms value4
end Port7
