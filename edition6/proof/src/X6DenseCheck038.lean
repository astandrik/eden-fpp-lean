import X6Dense038F

namespace Raw1184.F38
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 10) = true := by decide +kernel
theorem cross0_828_h68 : take 68 6 (entry.slotOK Stone.book 10) = true := by decide +kernel
theorem cross0_828_h74 : take 74 6 (entry.slotOK Stone.book 10) = true := by decide +kernel
theorem cross0_828_h80 : take 80 18 (entry.slotOK Stone.book 10) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 10) = true := by decide +kernel
theorem cross0_828_h0_74 : Raw1184.take 0 74 (entry.slotOK Stone.book 10) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 6) cross0_828_h0 cross0_828_h68
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 10) = true :=
  Raw1184.join (a := 80) (n := 18) (m := 61) cross0_828_h80 cross0_828_h98
theorem cross0_828_h74_159 : Raw1184.take 74 85 (entry.slotOK Stone.book 10) = true :=
  Raw1184.join (a := 74) (n := 6) (m := 79) cross0_828_h74 cross0_828_h80_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 10) = true :=
  Raw1184.join (a := 0) (n := 74) (m := 85) cross0_828_h0_74 cross0_828_h74_159
end Raw1184.F38
#print axioms Raw1184.F38.cross0_828_h0_159
