import X6Dense059F

namespace Raw1184.F59
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h65 : take 65 6 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h71 : take 71 5 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h76 : take 76 5 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h81 : take 81 9 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h90 : take 90 17 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h65_76 : Raw1184.take 65 11 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 65) (n := 6) (m := 5) cross0_828_h65 cross0_828_h71
theorem cross0_828_h0_76 : Raw1184.take 0 76 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 11) cross0_828_h0 cross0_828_h65_76
theorem cross0_828_h76_90 : Raw1184.take 76 14 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 76) (n := 5) (m := 9) cross0_828_h76 cross0_828_h81
theorem cross0_828_h90_159 : Raw1184.take 90 69 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 90) (n := 17) (m := 52) cross0_828_h90 cross0_828_h107
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 76) (n := 14) (m := 69) cross0_828_h76_90 cross0_828_h90_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 76) (m := 83) cross0_828_h0_76 cross0_828_h76_159
end Raw1184.F59
#print axioms Raw1184.F59.cross0_828_h0_159
