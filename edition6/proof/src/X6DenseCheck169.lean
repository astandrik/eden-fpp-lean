import X6Dense169F

namespace Raw1184.F169
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 73 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h73 : take 73 14 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h87 : take 87 72 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h73_159 : Raw1184.take 73 86 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 73) (n := 14) (m := 72) cross0_828_h73 cross0_828_h87
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 86) cross0_828_h0 cross0_828_h73_159
end Raw1184.F169
#print axioms Raw1184.F169.cross0_828_h0_159
