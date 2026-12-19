import X6Dense010F

namespace Raw1184.F10
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 75 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h75 : take 75 7 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h82 : take 82 8 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h90 : take 90 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h96 : take 96 26 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h122 : take 122 37 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h75_90 : Raw1184.take 75 15 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 75) (n := 7) (m := 8) cross0_828_h75 cross0_828_h82
theorem cross0_828_h0_90 : Raw1184.take 0 90 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 75) (m := 15) cross0_828_h0 cross0_828_h75_90
theorem cross0_828_h96_159 : Raw1184.take 96 63 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 96) (n := 26) (m := 37) cross0_828_h96 cross0_828_h122
theorem cross0_828_h90_159 : Raw1184.take 90 69 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 90) (n := 6) (m := 63) cross0_828_h90 cross0_828_h96_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 90) (m := 69) cross0_828_h0_90 cross0_828_h90_159
end Raw1184.F10
#print axioms Raw1184.F10.cross0_828_h0_159
