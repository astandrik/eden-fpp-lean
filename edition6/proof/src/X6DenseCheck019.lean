import X6Dense019F

namespace Raw1184.F19
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65 : take 65 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h68 : take 68 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h71 : take 71 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h74 : take 74 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h77 : take 77 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h83 : take 83 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h87 : take 87 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h91 : take 91 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h98 : take 98 9 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65_71 : Raw1184.take 65 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 65) (n := 3) (m := 3) cross0_828_h65 cross0_828_h68
theorem cross0_828_h0_71 : Raw1184.take 0 71 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 6) cross0_828_h0 cross0_828_h65_71
theorem cross0_828_h74_80 : Raw1184.take 74 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 74) (n := 3) (m := 3) cross0_828_h74 cross0_828_h77
theorem cross0_828_h71_80 : Raw1184.take 71 9 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 71) (n := 3) (m := 6) cross0_828_h71 cross0_828_h74_80
theorem cross0_828_h0_80 : Raw1184.take 0 80 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 71) (m := 9) cross0_828_h0_71 cross0_828_h71_80
theorem cross0_828_h83_91 : Raw1184.take 83 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 4) (m := 4) cross0_828_h83 cross0_828_h87
theorem cross0_828_h80_91 : Raw1184.take 80 11 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 3) (m := 8) cross0_828_h80 cross0_828_h83_91
theorem cross0_828_h98_159 : Raw1184.take 98 61 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 98) (n := 9) (m := 52) cross0_828_h98 cross0_828_h107
theorem cross0_828_h91_159 : Raw1184.take 91 68 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 91) (n := 7) (m := 61) cross0_828_h91 cross0_828_h98_159
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 11) (m := 68) cross0_828_h80_91 cross0_828_h91_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 80) (m := 79) cross0_828_h0_80 cross0_828_h80_159
end Raw1184.F19
#print axioms Raw1184.F19.cross0_828_h0_159
