import X6Dense159F

namespace Raw1184.F159
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h5 : take 5 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h10 : take 10 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h15 : take 15 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h20 : take 20 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h25 : take 25 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h30 : take 30 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h35 : take 35 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h40 : take 40 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h45 : take 45 14 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h59 : take 59 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h64 : take 64 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h70 : take 70 28 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h5_15 : Raw1184.take 5 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 5) (n := 5) (m := 5) cross0_828_h5 cross0_828_h10
theorem cross0_828_h0_15 : Raw1184.take 0 15 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 10) cross0_828_h0 cross0_828_h5_15
theorem cross0_828_h15_25 : Raw1184.take 15 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 15) (n := 5) (m := 5) cross0_828_h15 cross0_828_h20
theorem cross0_828_h25_35 : Raw1184.take 25 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 25) (n := 5) (m := 5) cross0_828_h25 cross0_828_h30
theorem cross0_828_h15_35 : Raw1184.take 15 20 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 15) (n := 10) (m := 10) cross0_828_h15_25 cross0_828_h25_35
theorem cross0_828_h0_35 : Raw1184.take 0 35 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 15) (m := 20) cross0_828_h0_15 cross0_828_h15_35
theorem cross0_828_h40_59 : Raw1184.take 40 19 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 40) (n := 5) (m := 14) cross0_828_h40 cross0_828_h45
theorem cross0_828_h35_59 : Raw1184.take 35 24 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 19) cross0_828_h35 cross0_828_h40_59
theorem cross0_828_h59_70 : Raw1184.take 59 11 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 59) (n := 5) (m := 6) cross0_828_h59 cross0_828_h64
theorem cross0_828_h70_159 : Raw1184.take 70 89 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 70) (n := 28) (m := 61) cross0_828_h70 cross0_828_h98
theorem cross0_828_h59_159 : Raw1184.take 59 100 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 59) (n := 11) (m := 89) cross0_828_h59_70 cross0_828_h70_159
theorem cross0_828_h35_159 : Raw1184.take 35 124 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 35) (n := 24) (m := 100) cross0_828_h35_59 cross0_828_h59_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 35) (m := 124) cross0_828_h0_35 cross0_828_h35_159
end Raw1184.F159
#print axioms Raw1184.F159.cross0_828_h0_159
