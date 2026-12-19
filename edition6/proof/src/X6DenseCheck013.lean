import X6Dense013F

namespace Raw1184.F13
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
theorem cross0_828_h45 : take 45 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h50 : take 50 16 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h66 : take 66 7 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h73 : take 73 7 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h80 : take 80 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h85 : take 85 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h91 : take 91 7 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h98 : take 98 21 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h119 : take 119 40 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h0_10 : Raw1184.take 0 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 5) cross0_828_h0 cross0_828_h5
theorem cross0_828_h10_20 : Raw1184.take 10 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 10) (n := 5) (m := 5) cross0_828_h10 cross0_828_h15
theorem cross0_828_h0_20 : Raw1184.take 0 20 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 10) (m := 10) cross0_828_h0_10 cross0_828_h10_20
theorem cross0_828_h20_30 : Raw1184.take 20 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 20) (n := 5) (m := 5) cross0_828_h20 cross0_828_h25
theorem cross0_828_h35_45 : Raw1184.take 35 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 35) (n := 5) (m := 5) cross0_828_h35 cross0_828_h40
theorem cross0_828_h30_45 : Raw1184.take 30 15 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 30) (n := 5) (m := 10) cross0_828_h30 cross0_828_h35_45
theorem cross0_828_h20_45 : Raw1184.take 20 25 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 20) (n := 10) (m := 15) cross0_828_h20_30 cross0_828_h30_45
theorem cross0_828_h0_45 : Raw1184.take 0 45 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 20) (m := 25) cross0_828_h0_20 cross0_828_h20_45
theorem cross0_828_h45_66 : Raw1184.take 45 21 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 45) (n := 5) (m := 16) cross0_828_h45 cross0_828_h50
theorem cross0_828_h66_80 : Raw1184.take 66 14 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 66) (n := 7) (m := 7) cross0_828_h66 cross0_828_h73
theorem cross0_828_h45_80 : Raw1184.take 45 35 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 45) (n := 21) (m := 14) cross0_828_h45_66 cross0_828_h66_80
theorem cross0_828_h80_91 : Raw1184.take 80 11 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 80) (n := 5) (m := 6) cross0_828_h80 cross0_828_h85
theorem cross0_828_h98_159 : Raw1184.take 98 61 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 98) (n := 21) (m := 40) cross0_828_h98 cross0_828_h119
theorem cross0_828_h91_159 : Raw1184.take 91 68 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 91) (n := 7) (m := 61) cross0_828_h91 cross0_828_h98_159
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 80) (n := 11) (m := 68) cross0_828_h80_91 cross0_828_h91_159
theorem cross0_828_h45_159 : Raw1184.take 45 114 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 45) (n := 35) (m := 79) cross0_828_h45_80 cross0_828_h80_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 45) (m := 114) cross0_828_h0_45 cross0_828_h45_159
end Raw1184.F13
#print axioms Raw1184.F13.cross0_828_h0_159
