import X6Dense067F

namespace Raw1184.F67
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 84 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h84 : take 84 75 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 0) (n := 84) (m := 75) cross0_828_h0 cross0_828_h84
end Raw1184.F67
#print axioms Raw1184.F67.cross0_828_h0_159
