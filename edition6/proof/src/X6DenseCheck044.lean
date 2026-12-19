import X6Dense044F

namespace Raw1184.F44
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 87 (entry.slotOK Stone.book 5) = true := by decide +kernel
theorem cross0_828_h87 : take 87 8 (entry.slotOK Stone.book 5) = true := by decide +kernel
theorem cross0_828_h95 : take 95 12 (entry.slotOK Stone.book 5) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 5) = true := by decide +kernel
theorem cross0_828_h0_95 : Raw1184.take 0 95 (entry.slotOK Stone.book 5) = true :=
  Raw1184.join (a := 0) (n := 87) (m := 8) cross0_828_h0 cross0_828_h87
theorem cross0_828_h95_159 : Raw1184.take 95 64 (entry.slotOK Stone.book 5) = true :=
  Raw1184.join (a := 95) (n := 12) (m := 52) cross0_828_h95 cross0_828_h107
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 5) = true :=
  Raw1184.join (a := 0) (n := 95) (m := 64) cross0_828_h0_95 cross0_828_h95_159
end Raw1184.F44
#print axioms Raw1184.F44.cross0_828_h0_159
