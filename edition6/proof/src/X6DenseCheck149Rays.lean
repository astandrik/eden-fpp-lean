import X6Dense149S

namespace Raw1184.F149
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
theorem rr48 : take 48 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr52 : take 52 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr56 : take 56 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr60 : take 60 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr64 : take 64 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr68 : take 68 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr72 : take 72 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr76 : take 76 3 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr0_8 : Raw1184.take 0 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 4) rr0 rr4
theorem rr12_20 : Raw1184.take 12 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 12) (n := 4) (m := 4) rr12 rr16
theorem rr8_20 : Raw1184.take 8 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 8) (n := 4) (m := 8) rr8 rr12_20
theorem rr0_20 : Raw1184.take 0 20 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 8) (m := 12) rr0_8 rr8_20
theorem rr20_28 : Raw1184.take 20 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 20) (n := 4) (m := 4) rr20 rr24
theorem rr32_40 : Raw1184.take 32 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 32) (n := 4) (m := 4) rr32 rr36
theorem rr28_40 : Raw1184.take 28 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 28) (n := 4) (m := 8) rr28 rr32_40
theorem rr20_40 : Raw1184.take 20 20 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 20) (n := 8) (m := 12) rr20_28 rr28_40
theorem rr0_40 : Raw1184.take 0 40 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 20) (m := 20) rr0_20 rr20_40
theorem rr40_48 : Raw1184.take 40 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 40) (n := 4) (m := 4) rr40 rr44
theorem rr52_60 : Raw1184.take 52 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 52) (n := 4) (m := 4) rr52 rr56
theorem rr48_60 : Raw1184.take 48 12 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 48) (n := 4) (m := 8) rr48 rr52_60
theorem rr40_60 : Raw1184.take 40 20 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 40) (n := 8) (m := 12) rr40_48 rr48_60
theorem rr60_68 : Raw1184.take 60 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 60) (n := 4) (m := 4) rr60 rr64
theorem rr72_79 : Raw1184.take 72 7 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 72) (n := 4) (m := 3) rr72 rr76
theorem rr68_79 : Raw1184.take 68 11 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 68) (n := 4) (m := 7) rr68 rr72_79
theorem rr60_79 : Raw1184.take 60 19 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 60) (n := 8) (m := 11) rr60_68 rr68_79
theorem rr40_79 : Raw1184.take 40 39 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 40) (n := 20) (m := 19) rr40_60 rr60_79
theorem rr0_79 : Raw1184.take 0 79 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 40) (m := 39) rr0_40 rr40_79
end Raw1184.F149
#print axioms Raw1184.F149.rr0_79
