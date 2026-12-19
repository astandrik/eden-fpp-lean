import X6Dense055F

namespace Raw1184.F55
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
theorem cross0_828_h45 : take 45 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h50 : take 50 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h56 : take 56 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h63 : take 63 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h70 : take 70 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h76 : take 76 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h84 : take 84 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h92 : take 92 67 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h0_10 : Raw1184.take 0 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 5) cross0_828_h0 cross0_828_h5
theorem cross0_828_h10_20 : Raw1184.take 10 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 10) (n := 5) (m := 5) cross0_828_h10 cross0_828_h15
theorem cross0_828_h0_20 : Raw1184.take 0 20 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 10) (m := 10) cross0_828_h0_10 cross0_828_h10_20
theorem cross0_828_h20_30 : Raw1184.take 20 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 20) (n := 5) (m := 5) cross0_828_h20 cross0_828_h25
theorem cross0_828_h30_40 : Raw1184.take 30 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 30) (n := 5) (m := 5) cross0_828_h30 cross0_828_h35
theorem cross0_828_h20_40 : Raw1184.take 20 20 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 20) (n := 10) (m := 10) cross0_828_h20_30 cross0_828_h30_40
theorem cross0_828_h0_40 : Raw1184.take 0 40 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 20) (m := 20) cross0_828_h0_20 cross0_828_h20_40
theorem cross0_828_h40_50 : Raw1184.take 40 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 40) (n := 5) (m := 5) cross0_828_h40 cross0_828_h45
theorem cross0_828_h50_63 : Raw1184.take 50 13 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 50) (n := 6) (m := 7) cross0_828_h50 cross0_828_h56
theorem cross0_828_h40_63 : Raw1184.take 40 23 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 40) (n := 10) (m := 13) cross0_828_h40_50 cross0_828_h50_63
theorem cross0_828_h63_76 : Raw1184.take 63 13 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 63) (n := 7) (m := 6) cross0_828_h63 cross0_828_h70
theorem cross0_828_h84_159 : Raw1184.take 84 75 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 84) (n := 8) (m := 67) cross0_828_h84 cross0_828_h92
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 76) (n := 8) (m := 75) cross0_828_h76 cross0_828_h84_159
theorem cross0_828_h63_159 : Raw1184.take 63 96 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 63) (n := 13) (m := 83) cross0_828_h63_76 cross0_828_h76_159
theorem cross0_828_h40_159 : Raw1184.take 40 119 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 40) (n := 23) (m := 96) cross0_828_h40_63 cross0_828_h63_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 40) (m := 119) cross0_828_h0_40 cross0_828_h40_159
end Raw1184.F55
#print axioms Raw1184.F55.cross0_828_h0_159
