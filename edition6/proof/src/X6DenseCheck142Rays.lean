import X6Dense142S

namespace Raw1184.F142
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr0_8 : Raw1184.take 0 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 4) rr0 rr4
end Raw1184.F142
#print axioms Raw1184.F142.rr0_8
