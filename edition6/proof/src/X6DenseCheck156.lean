import X6Dense156F

namespace Raw1184.F156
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
theorem cross0_828_h50 : take 50 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h57 : take 57 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h65 : take 65 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h70 : take 70 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h75 : take 75 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h81 : take 81 9 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h90 : take 90 23 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h113 : take 113 46 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h0_10 : Raw1184.take 0 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 5) cross0_828_h0 cross0_828_h5
theorem cross0_828_h10_20 : Raw1184.take 10 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 10) (n := 5) (m := 5) cross0_828_h10 cross0_828_h15
theorem cross0_828_h0_20 : Raw1184.take 0 20 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 10) (m := 10) cross0_828_h0_10 cross0_828_h10_20
theorem cross0_828_h20_30 : Raw1184.take 20 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 20) (n := 5) (m := 5) cross0_828_h20 cross0_828_h25
theorem cross0_828_h35_45 : Raw1184.take 35 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 5) cross0_828_h35 cross0_828_h40
theorem cross0_828_h30_45 : Raw1184.take 30 15 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 30) (n := 5) (m := 10) cross0_828_h30 cross0_828_h35_45
theorem cross0_828_h20_45 : Raw1184.take 20 25 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 20) (n := 10) (m := 15) cross0_828_h20_30 cross0_828_h30_45
theorem cross0_828_h0_45 : Raw1184.take 0 45 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 20) (m := 25) cross0_828_h0_20 cross0_828_h20_45
theorem cross0_828_h45_57 : Raw1184.take 45 12 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 45) (n := 5) (m := 7) cross0_828_h45 cross0_828_h50
theorem cross0_828_h57_70 : Raw1184.take 57 13 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 57) (n := 8) (m := 5) cross0_828_h57 cross0_828_h65
theorem cross0_828_h45_70 : Raw1184.take 45 25 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 45) (n := 12) (m := 13) cross0_828_h45_57 cross0_828_h57_70
theorem cross0_828_h70_81 : Raw1184.take 70 11 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 70) (n := 5) (m := 6) cross0_828_h70 cross0_828_h75
theorem cross0_828_h90_159 : Raw1184.take 90 69 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 90) (n := 23) (m := 46) cross0_828_h90 cross0_828_h113
theorem cross0_828_h81_159 : Raw1184.take 81 78 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 81) (n := 9) (m := 69) cross0_828_h81 cross0_828_h90_159
theorem cross0_828_h70_159 : Raw1184.take 70 89 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 70) (n := 11) (m := 78) cross0_828_h70_81 cross0_828_h81_159
theorem cross0_828_h45_159 : Raw1184.take 45 114 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 45) (n := 25) (m := 89) cross0_828_h45_70 cross0_828_h70_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 45) (m := 114) cross0_828_h0_45 cross0_828_h45_159
end Raw1184.F156
#print axioms Raw1184.F156.cross0_828_h0_159
