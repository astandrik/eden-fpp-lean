import X6Dense165F

namespace Raw1184.F165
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
theorem cross0_828_h50 : take 50 12 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h62 : take 62 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h69 : take 69 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h74 : take 74 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h81 : take 81 78 (entry.slotOK Stone.book 0) = true := by decide +kernel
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
theorem cross0_828_h35_45 : Raw1184.take 35 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 5) cross0_828_h35 cross0_828_h40
theorem cross0_828_h45_62 : Raw1184.take 45 17 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 45) (n := 5) (m := 12) cross0_828_h45 cross0_828_h50
theorem cross0_828_h35_62 : Raw1184.take 35 27 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 10) (m := 17) cross0_828_h35_45 cross0_828_h45_62
theorem cross0_828_h62_74 : Raw1184.take 62 12 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 62) (n := 7) (m := 5) cross0_828_h62 cross0_828_h69
theorem cross0_828_h74_159 : Raw1184.take 74 85 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 74) (n := 7) (m := 78) cross0_828_h74 cross0_828_h81
theorem cross0_828_h62_159 : Raw1184.take 62 97 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 62) (n := 12) (m := 85) cross0_828_h62_74 cross0_828_h74_159
theorem cross0_828_h35_159 : Raw1184.take 35 124 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 35) (n := 27) (m := 97) cross0_828_h35_62 cross0_828_h62_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 35) (m := 124) cross0_828_h0_35 cross0_828_h35_159
end Raw1184.F165
#print axioms Raw1184.F165.cross0_828_h0_159
