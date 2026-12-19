import X6Dense039F

namespace Raw1184.F39
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 66 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h66 : take 66 9 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h75 : take 75 6 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h81 : take 81 78 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h0_75 : Raw1184.take 0 75 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 66) (m := 9) cross0_828_h0 cross0_828_h66
theorem cross0_828_h75_159 : Raw1184.take 75 84 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 75) (n := 6) (m := 78) cross0_828_h75 cross0_828_h81
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 75) (m := 84) cross0_828_h0_75 cross0_828_h75_159
end Raw1184.F39
#print axioms Raw1184.F39.cross0_828_h0_159
