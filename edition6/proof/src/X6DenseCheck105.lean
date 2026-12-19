import X6Dense105F

namespace Raw1184.F105
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h65 : take 65 7 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h75 : take 75 3 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h78 : take 78 3 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h81 : take 81 8 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h89 : take 89 15 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h104 : take 104 55 (entry.slotOK Stone.book 8) = true := by decide +kernel
theorem cross0_828_h0_72 : Raw1184.take 0 72 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 7) cross0_828_h0 cross0_828_h65
theorem cross0_828_h72_78 : Raw1184.take 72 6 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 72) (n := 3) (m := 3) cross0_828_h72 cross0_828_h75
theorem cross0_828_h0_78 : Raw1184.take 0 78 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 6) cross0_828_h0_72 cross0_828_h72_78
theorem cross0_828_h78_89 : Raw1184.take 78 11 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 78) (n := 3) (m := 8) cross0_828_h78 cross0_828_h81
theorem cross0_828_h89_159 : Raw1184.take 89 70 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 89) (n := 15) (m := 55) cross0_828_h89 cross0_828_h104
theorem cross0_828_h78_159 : Raw1184.take 78 81 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 78) (n := 11) (m := 70) cross0_828_h78_89 cross0_828_h89_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 8) = true :=
  Raw1184.join (a := 0) (n := 78) (m := 81) cross0_828_h0_78 cross0_828_h78_159
end Raw1184.F105
#print axioms Raw1184.F105.cross0_828_h0_159
