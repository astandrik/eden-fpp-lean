import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table5 :
    rowEq (primitive (priceAt 1 8 8 38639 33413))
      (mul 1 contact5) = true := by decide +kernel

theorem value5 (x : Change) :
    priceAt 1 8 8 38639 33413 x = 1 * evaluate contact5 x :=
  response table5 x

#print axioms table5
#print axioms value5
end Port7
