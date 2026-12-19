import X6Dense154F

namespace Raw1184.F154
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h68 : take 68 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h73 : take 73 10 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h83 : take 83 76 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h0_73 : Raw1184.take 0 73 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 5) cross0_828_h0 cross0_828_h68
theorem cross0_828_h73_159 : Raw1184.take 73 86 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 73) (n := 10) (m := 76) cross0_828_h73 cross0_828_h83
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 86) cross0_828_h0_73 cross0_828_h73_159
end Raw1184.F154
#print axioms Raw1184.F154.cross0_828_h0_159
