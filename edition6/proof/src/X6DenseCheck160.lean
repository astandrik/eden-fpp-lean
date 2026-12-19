import X6Dense160F

namespace Raw1184.F160
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 71 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h71 : take 71 27 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h71_159 : Raw1184.take 71 88 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 71) (n := 27) (m := 61) cross0_828_h71 cross0_828_h98
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 71) (m := 88) cross0_828_h0 cross0_828_h71_159
end Raw1184.F160
#print axioms Raw1184.F160.cross0_828_h0_159
