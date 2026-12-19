import X6Dense155F

namespace Raw1184.F155
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h65 : take 65 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h70 : take 70 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h76 : take 76 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h83 : take 83 21 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h104 : take 104 55 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h65_76 : Raw1184.take 65 11 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 65) (n := 5) (m := 6) cross0_828_h65 cross0_828_h70
theorem cross0_828_h0_76 : Raw1184.take 0 76 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 11) cross0_828_h0 cross0_828_h65_76
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 83) (n := 21) (m := 55) cross0_828_h83 cross0_828_h104
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 76) (n := 7) (m := 76) cross0_828_h76 cross0_828_h83_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 76) (m := 83) cross0_828_h0_76 cross0_828_h76_159
end Raw1184.F155
#print axioms Raw1184.F155.cross0_828_h0_159
