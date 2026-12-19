import X6Dense034F

namespace Raw1184.F34
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h5 : take 5 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h10 : take 10 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h15 : take 15 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h20 : take 20 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h25 : take 25 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h30 : take 30 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h35 : take 35 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h40 : take 40 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h45 : take 45 18 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h63 : take 63 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h68 : take 68 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h76 : take 76 13 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h89 : take 89 70 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h5_15 : Raw1184.take 5 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 5) (n := 5) (m := 5) cross0_828_h5 cross0_828_h10
theorem cross0_828_h0_15 : Raw1184.take 0 15 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 10) cross0_828_h0 cross0_828_h5_15
theorem cross0_828_h15_25 : Raw1184.take 15 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 15) (n := 5) (m := 5) cross0_828_h15 cross0_828_h20
theorem cross0_828_h25_35 : Raw1184.take 25 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 25) (n := 5) (m := 5) cross0_828_h25 cross0_828_h30
theorem cross0_828_h15_35 : Raw1184.take 15 20 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 15) (n := 10) (m := 10) cross0_828_h15_25 cross0_828_h25_35
theorem cross0_828_h0_35 : Raw1184.take 0 35 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 15) (m := 20) cross0_828_h0_15 cross0_828_h15_35
theorem cross0_828_h40_63 : Raw1184.take 40 23 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 40) (n := 5) (m := 18) cross0_828_h40 cross0_828_h45
theorem cross0_828_h35_63 : Raw1184.take 35 28 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 23) cross0_828_h35 cross0_828_h40_63
theorem cross0_828_h63_76 : Raw1184.take 63 13 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 63) (n := 5) (m := 8) cross0_828_h63 cross0_828_h68
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 76) (n := 13) (m := 70) cross0_828_h76 cross0_828_h89
theorem cross0_828_h63_159 : Raw1184.take 63 96 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 63) (n := 13) (m := 83) cross0_828_h63_76 cross0_828_h76_159
theorem cross0_828_h35_159 : Raw1184.take 35 124 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 28) (m := 96) cross0_828_h35_63 cross0_828_h63_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 35) (m := 124) cross0_828_h0_35 cross0_828_h35_159
end Raw1184.F34
#print axioms Raw1184.F34.cross0_828_h0_159
