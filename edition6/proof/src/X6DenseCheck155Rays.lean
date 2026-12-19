import X6Dense155F

namespace Raw1184.F155
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 3 (entry.rowOK Stone.book) = true := by decide +kernel
end Raw1184.F155
#print axioms Raw1184.F155.rr0
