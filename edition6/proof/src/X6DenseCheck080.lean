import X6Dense080F

namespace Raw1184.F80
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 59 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h59 : take 59 6 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h65 : take 65 3 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h68 : take 68 3 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h71 : take 71 3 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h74 : take 74 3 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h77 : take 77 4 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h81 : take 81 5 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h86 : take 86 12 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 9) = true := by decide +kernel
theorem cross0_828_h0_65 : Raw1184.take 0 65 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 0) (n := 59) (m := 6) cross0_828_h0 cross0_828_h59
theorem cross0_828_h68_74 : Raw1184.take 68 6 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 68) (n := 3) (m := 3) cross0_828_h68 cross0_828_h71
theorem cross0_828_h65_74 : Raw1184.take 65 9 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 65) (n := 3) (m := 6) cross0_828_h65 cross0_828_h68_74
theorem cross0_828_h0_74 : Raw1184.take 0 74 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 9) cross0_828_h0_65 cross0_828_h65_74
theorem cross0_828_h74_81 : Raw1184.take 74 7 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 74) (n := 3) (m := 4) cross0_828_h74 cross0_828_h77
theorem cross0_828_h86_159 : Raw1184.take 86 73 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 86) (n := 12) (m := 61) cross0_828_h86 cross0_828_h98
theorem cross0_828_h81_159 : Raw1184.take 81 78 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 81) (n := 5) (m := 73) cross0_828_h81 cross0_828_h86_159
theorem cross0_828_h74_159 : Raw1184.take 74 85 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 74) (n := 7) (m := 78) cross0_828_h74_81 cross0_828_h81_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 9) = true :=
  Raw1184.join (a := 0) (n := 74) (m := 85) cross0_828_h0_74 cross0_828_h74_159
end Raw1184.F80
#print axioms Raw1184.F80.cross0_828_h0_159
