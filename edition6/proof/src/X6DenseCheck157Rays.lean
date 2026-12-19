import X6Dense157S

namespace Raw1184.F157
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
theorem rr24 : take 24 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr28 : take 28 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr32 : take 32 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr36 : take 36 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr40 : take 40 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr44 : take 44 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr48 : take 48 2 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4_12 : Raw1184.take 4 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 4) rr4 rr8
theorem rr0_12 : Raw1184.take 0 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 8) rr0 rr4_12
theorem rr16_24 : Raw1184.take 16 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 16) (n := 4) (m := 4) rr16 rr20
theorem rr12_24 : Raw1184.take 12 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 12) (n := 4) (m := 8) rr12 rr16_24
theorem rr0_24 : Raw1184.take 0 24 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 12) (m := 12) rr0_12 rr12_24
theorem rr28_36 : Raw1184.take 28 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 28) (n := 4) (m := 4) rr28 rr32
theorem rr24_36 : Raw1184.take 24 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 24) (n := 4) (m := 8) rr24 rr28_36
theorem rr36_44 : Raw1184.take 36 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 36) (n := 4) (m := 4) rr36 rr40
theorem rr44_50 : Raw1184.take 44 6 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 44) (n := 4) (m := 2) rr44 rr48
theorem rr36_50 : Raw1184.take 36 14 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 36) (n := 8) (m := 6) rr36_44 rr44_50
theorem rr24_50 : Raw1184.take 24 26 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 24) (n := 12) (m := 14) rr24_36 rr36_50
theorem rr0_50 : Raw1184.take 0 50 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 24) (m := 26) rr0_24 rr24_50
end Raw1184.F157
#print axioms Raw1184.F157.rr0_50
