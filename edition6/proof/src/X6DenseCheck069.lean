import X6Dense069F

namespace Raw1184.F69
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h5 : take 5 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h10 : take 10 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h15 : take 15 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h20 : take 20 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h25 : take 25 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h30 : take 30 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h35 : take 35 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h40 : take 40 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h45 : take 45 21 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h66 : take 66 12 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h78 : take 78 9 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h87 : take 87 14 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h101 : take 101 58 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h5_15 : Raw1184.take 5 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 5) (n := 5) (m := 5) cross0_828_h5 cross0_828_h10
theorem cross0_828_h0_15 : Raw1184.take 0 15 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 10) cross0_828_h0 cross0_828_h5_15
theorem cross0_828_h15_25 : Raw1184.take 15 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 15) (n := 5) (m := 5) cross0_828_h15 cross0_828_h20
theorem cross0_828_h25_35 : Raw1184.take 25 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 25) (n := 5) (m := 5) cross0_828_h25 cross0_828_h30
theorem cross0_828_h15_35 : Raw1184.take 15 20 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 15) (n := 10) (m := 10) cross0_828_h15_25 cross0_828_h25_35
theorem cross0_828_h0_35 : Raw1184.take 0 35 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 15) (m := 20) cross0_828_h0_15 cross0_828_h15_35
theorem cross0_828_h40_66 : Raw1184.take 40 26 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 5) (m := 21) cross0_828_h40 cross0_828_h45
theorem cross0_828_h35_66 : Raw1184.take 35 31 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 26) cross0_828_h35 cross0_828_h40_66
theorem cross0_828_h66_87 : Raw1184.take 66 21 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 66) (n := 12) (m := 9) cross0_828_h66 cross0_828_h78
theorem cross0_828_h87_159 : Raw1184.take 87 72 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 87) (n := 14) (m := 58) cross0_828_h87 cross0_828_h101
theorem cross0_828_h66_159 : Raw1184.take 66 93 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 66) (n := 21) (m := 72) cross0_828_h66_87 cross0_828_h87_159
theorem cross0_828_h35_159 : Raw1184.take 35 124 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 35) (n := 31) (m := 93) cross0_828_h35_66 cross0_828_h66_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 35) (m := 124) cross0_828_h0_35 cross0_828_h35_159
end Raw1184.F69
#print axioms Raw1184.F69.cross0_828_h0_159
