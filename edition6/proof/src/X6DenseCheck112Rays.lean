import X6Dense112S

namespace Raw1184.F112
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 1 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4_9 : Raw1184.take 4 5 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 1) rr4 rr8
theorem rr0_9 : Raw1184.take 0 9 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 5) rr0 rr4_9
end Raw1184.F112
#print axioms Raw1184.F112.rr0_9
