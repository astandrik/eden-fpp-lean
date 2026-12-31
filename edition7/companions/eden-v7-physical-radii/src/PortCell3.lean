import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table3 :
    rowEq (primitive (priceAt 6 9 8 34553 41988))
      (mul 1000000000000 contact3) = true := by decide +kernel

theorem value3 (x : Change) :
    priceAt 6 9 8 34553 41988 x = 1000000000000 * evaluate contact3 x :=
  response table3 x

#print axioms table3
#print axioms value3
end Port7
