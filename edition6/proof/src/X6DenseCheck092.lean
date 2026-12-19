import X6Dense092F

namespace Raw1184.F92
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 76 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h76 : take 76 11 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h87 : take 87 72 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 76) (n := 11) (m := 72) cross0_828_h76 cross0_828_h87
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 76) (m := 83) cross0_828_h0 cross0_828_h76_159
end Raw1184.F92
#print axioms Raw1184.F92.cross0_828_h0_159
