import X6Dense136S

namespace Raw1184.F136
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4_12 : Raw1184.take 4 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 4) rr4 rr8
theorem rr0_12 : Raw1184.take 0 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 8) rr0 rr4_12
end Raw1184.F136
#print axioms Raw1184.F136.rr0_12
