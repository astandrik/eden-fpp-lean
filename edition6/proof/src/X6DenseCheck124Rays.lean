import X6Dense124S

namespace Raw1184.F124
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr12 : take 12 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr16 : take 16 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr20 : take 20 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr24 : take 24 1 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4_12 : Raw1184.take 4 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 4) rr4 rr8
theorem rr0_12 : Raw1184.take 0 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 8) rr0 rr4_12
theorem rr12_20 : Raw1184.take 12 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 12) (n := 4) (m := 4) rr12 rr16
theorem rr20_25 : Raw1184.take 20 5 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 20) (n := 4) (m := 1) rr20 rr24
theorem rr12_25 : Raw1184.take 12 13 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 12) (n := 8) (m := 5) rr12_20 rr20_25
theorem rr0_25 : Raw1184.take 0 25 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 12) (m := 13) rr0_12 rr12_25
end Raw1184.F124
#print axioms Raw1184.F124.rr0_25
