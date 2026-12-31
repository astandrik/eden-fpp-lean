import PortRow7

/- Direct equality of thirteen signed integers. The normalization factor
for the two signals has already been accounted for in the common proof. -/
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table6 :
    rowEq (primitive (priceAt 0 8 8 35754 38801))
      (mul 1 contact6) = true := by decide +kernel

theorem value6 (x : Change) :
    priceAt 0 8 8 35754 38801 x = 1 * evaluate contact6 x :=
  response table6 x

#print axioms table6
#print axioms value6
end Port7
