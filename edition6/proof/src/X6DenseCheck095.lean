import X6Dense095F

namespace Raw1184.F95
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 72 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h72 : take 72 87 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 87) cross0_828_h0 cross0_828_h72
end Raw1184.F95
#print axioms Raw1184.F95.cross0_828_h0_159
