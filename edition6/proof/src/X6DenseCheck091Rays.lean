import X6Dense091S

namespace Raw1184.F91
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr12 : take 12 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr0_8 : Raw1184.take 0 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 4) rr0 rr4
theorem rr8_16 : Raw1184.take 8 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 8) (n := 4) (m := 4) rr8 rr12
theorem rr0_16 : Raw1184.take 0 16 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 8) (m := 8) rr0_8 rr8_16
end Raw1184.F91
#print axioms Raw1184.F91.rr0_16
