import X6Dense082F

namespace Raw1184.F82
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h68 : take 68 7 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h75 : take 75 5 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h80 : take 80 10 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h90 : take 90 69 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h0_75 : Raw1184.take 0 75 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 7) cross0_828_h0 cross0_828_h68
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 80) (n := 10) (m := 69) cross0_828_h80 cross0_828_h90
theorem cross0_828_h75_159 : Raw1184.take 75 84 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 75) (n := 5) (m := 79) cross0_828_h75 cross0_828_h80_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 0) (n := 75) (m := 84) cross0_828_h0_75 cross0_828_h75_159
end Raw1184.F82
#print axioms Raw1184.F82.cross0_828_h0_159
