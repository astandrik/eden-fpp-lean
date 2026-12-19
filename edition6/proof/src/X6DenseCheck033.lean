import X6Dense033F

namespace Raw1184.F33
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 101 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h101 : take 101 58 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 101) (m := 58) cross0_828_h0 cross0_828_h101
end Raw1184.F33
#print axioms Raw1184.F33.cross0_828_h0_159
