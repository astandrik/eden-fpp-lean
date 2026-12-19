import X6Dense144F

namespace Raw1184.F144
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 5 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr5 : take 5 1 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr0_6 : Raw1184.take 0 6 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 1) rr0 rr5
end Raw1184.F144
#print axioms Raw1184.F144.rr0_6
