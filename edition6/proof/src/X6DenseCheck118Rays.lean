import X6Dense118S

namespace Raw1184.F118
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr12 : take 12 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr16 : take 16 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr20 : take 20 1 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4_12 : Raw1184.take 4 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 4) rr4 rr8
theorem rr0_12 : Raw1184.take 0 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 8) rr0 rr4_12
theorem rr16_21 : Raw1184.take 16 5 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 16) (n := 4) (m := 1) rr16 rr20
theorem rr12_21 : Raw1184.take 12 9 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 12) (n := 4) (m := 5) rr12 rr16_21
theorem rr0_21 : Raw1184.take 0 21 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 12) (m := 9) rr0_12 rr12_21
end Raw1184.F118
#print axioms Raw1184.F118.rr0_21
