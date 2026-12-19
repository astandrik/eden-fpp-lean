import X6Dense138S

namespace Raw1184.F138
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 3 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4_11 : Raw1184.take 4 7 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 3) rr4 rr8
theorem rr0_11 : Raw1184.take 0 11 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 7) rr0 rr4_11
end Raw1184.F138
#print axioms Raw1184.F138.rr0_11
