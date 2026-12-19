import X6Dense132S

namespace Raw1184.F132
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem rr0 : take 0 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr4 : take 4 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr8 : take 8 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr12 : take 12 4 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr16 : take 16 3 (entry.rowOK Stone.book) = true := by decide +kernel
theorem rr0_8 : Raw1184.take 0 8 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 4) rr0 rr4
theorem rr12_19 : Raw1184.take 12 7 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 12) (n := 4) (m := 3) rr12 rr16
theorem rr8_19 : Raw1184.take 8 11 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 8) (n := 4) (m := 7) rr8 rr12_19
theorem rr0_19 : Raw1184.take 0 19 (entry.rowOK Stone.book) = true :=
  Raw1184.join (a := 0) (n := 8) (m := 11) rr0_8 rr8_19
end Raw1184.F132
#print axioms Raw1184.F132.rr0_19
