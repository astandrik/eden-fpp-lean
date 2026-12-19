import X6Dense110F

namespace Raw1184.F110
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
theorem cross0_828_h50 : take 50 39 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h89 : take 89 70 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h5_15 : Raw1184.take 5 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 5) (n := 5) (m := 5) cross0_828_h5 cross0_828_h10
theorem cross0_828_h0_15 : Raw1184.take 0 15 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 10) cross0_828_h0 cross0_828_h5_15
theorem cross0_828_h20_30 : Raw1184.take 20 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 20) (n := 5) (m := 5) cross0_828_h20 cross0_828_h25
theorem cross0_828_h15_30 : Raw1184.take 15 15 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 15) (n := 5) (m := 10) cross0_828_h15 cross0_828_h20_30
theorem cross0_828_h0_30 : Raw1184.take 0 30 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 15) (m := 15) cross0_828_h0_15 cross0_828_h15_30
theorem cross0_828_h35_45 : Raw1184.take 35 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 5) cross0_828_h35 cross0_828_h40
theorem cross0_828_h30_45 : Raw1184.take 30 15 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 30) (n := 5) (m := 10) cross0_828_h30 cross0_828_h35_45
theorem cross0_828_h50_159 : Raw1184.take 50 109 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 50) (n := 39) (m := 70) cross0_828_h50 cross0_828_h89
theorem cross0_828_h45_159 : Raw1184.take 45 114 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 45) (n := 5) (m := 109) cross0_828_h45 cross0_828_h50_159
theorem cross0_828_h30_159 : Raw1184.take 30 129 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 30) (n := 15) (m := 114) cross0_828_h30_45 cross0_828_h45_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 30) (m := 129) cross0_828_h0_30 cross0_828_h30_159
end Raw1184.F110
#print axioms Raw1184.F110.cross0_828_h0_159
