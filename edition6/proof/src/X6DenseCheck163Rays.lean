import X6Dense163F

namespace Raw1184.F163
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 1 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr0_5 : Raw1184.take 0 5 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 1) rr0 rr4
end Raw1184.F163
#print axioms Raw1184.F163.rr0_5
