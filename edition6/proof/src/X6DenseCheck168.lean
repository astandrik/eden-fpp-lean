import X6Dense168F

namespace Raw1184.F168
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 75 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h75 : take 75 23 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h75_159 : Raw1184.take 75 84 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 75) (n := 23) (m := 61) cross0_828_h75 cross0_828_h98
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 75) (m := 84) cross0_828_h0 cross0_828_h75_159
end Raw1184.F168
#print axioms Raw1184.F168.cross0_828_h0_159
