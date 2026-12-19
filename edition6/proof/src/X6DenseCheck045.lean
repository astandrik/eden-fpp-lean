import X6Dense045F

namespace Raw1184.F45
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h68 : take 68 5 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h73 : take 73 15 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h88 : take 88 71 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h0_73 : Raw1184.take 0 73 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 5) cross0_828_h0 cross0_828_h68
theorem cross0_828_h73_159 : Raw1184.take 73 86 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 73) (n := 15) (m := 71) cross0_828_h73 cross0_828_h88
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 86) cross0_828_h0_73 cross0_828_h73_159
end Raw1184.F45
#print axioms Raw1184.F45.cross0_828_h0_159
