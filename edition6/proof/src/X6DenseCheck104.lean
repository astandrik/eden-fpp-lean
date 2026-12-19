import X6Dense104F

namespace Raw1184.F104
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h65 : take 65 7 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h75 : take 75 3 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h78 : take 78 5 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h83 : take 83 15 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h65_75 : Raw1184.take 65 10 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 65) (n := 7) (m := 3) cross0_828_h65 cross0_828_h72
theorem cross0_828_h0_75 : Raw1184.take 0 75 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 10) cross0_828_h0 cross0_828_h65_75
theorem cross0_828_h75_83 : Raw1184.take 75 8 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 75) (n := 3) (m := 5) cross0_828_h75 cross0_828_h78
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 83) (n := 15) (m := 61) cross0_828_h83 cross0_828_h98
theorem cross0_828_h75_159 : Raw1184.take 75 84 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 75) (n := 8) (m := 76) cross0_828_h75_83 cross0_828_h83_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 0) (n := 75) (m := 84) cross0_828_h0_75 cross0_828_h75_159
end Raw1184.F104
#print axioms Raw1184.F104.cross0_828_h0_159
