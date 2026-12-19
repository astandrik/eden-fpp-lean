import X6Dense081F

namespace Raw1184.F81
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 67 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h67 : take 67 7 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h74 : take 74 5 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h79 : take 79 8 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h87 : take 87 72 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h0_74 : Raw1184.take 0 74 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 67) (m := 7) cross0_828_h0 cross0_828_h67
theorem cross0_828_h79_159 : Raw1184.take 79 80 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 79) (n := 8) (m := 72) cross0_828_h79 cross0_828_h87
theorem cross0_828_h74_159 : Raw1184.take 74 85 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 74) (n := 5) (m := 80) cross0_828_h74 cross0_828_h79_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 74) (m := 85) cross0_828_h0_74 cross0_828_h74_159
end Raw1184.F81
#print axioms Raw1184.F81.cross0_828_h0_159
