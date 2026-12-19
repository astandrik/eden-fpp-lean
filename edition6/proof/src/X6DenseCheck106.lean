import X6Dense106F

namespace Raw1184.F106
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 71 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h71 : take 71 8 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h79 : take 79 13 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h92 : take 92 67 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h0_79 : Raw1184.take 0 79 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 71) (m := 8) cross0_828_h0 cross0_828_h71
theorem cross0_828_h79_159 : Raw1184.take 79 80 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 79) (n := 13) (m := 67) cross0_828_h79 cross0_828_h92
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 79) (m := 80) cross0_828_h0_79 cross0_828_h79_159
end Raw1184.F106
#print axioms Raw1184.F106.cross0_828_h0_159
