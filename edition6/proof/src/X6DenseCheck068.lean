import X6Dense068F

namespace Raw1184.F68
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 51 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h51 : take 51 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h57 : take 57 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h63 : take 63 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h68 : take 68 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h74 : take 74 7 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h81 : take 81 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h86 : take 86 15 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h101 : take 101 58 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h0_57 : Raw1184.take 0 57 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 51) (m := 6) cross0_828_h0 cross0_828_h51
theorem cross0_828_h57_68 : Raw1184.take 57 11 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 57) (n := 6) (m := 5) cross0_828_h57 cross0_828_h63
theorem cross0_828_h0_68 : Raw1184.take 0 68 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 57) (m := 11) cross0_828_h0_57 cross0_828_h57_68
theorem cross0_828_h68_81 : Raw1184.take 68 13 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 68) (n := 6) (m := 7) cross0_828_h68 cross0_828_h74
theorem cross0_828_h86_159 : Raw1184.take 86 73 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 86) (n := 15) (m := 58) cross0_828_h86 cross0_828_h101
theorem cross0_828_h81_159 : Raw1184.take 81 78 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 81) (n := 5) (m := 73) cross0_828_h81 cross0_828_h86_159
theorem cross0_828_h68_159 : Raw1184.take 68 91 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 68) (n := 13) (m := 78) cross0_828_h68_81 cross0_828_h81_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 91) cross0_828_h0_68 cross0_828_h68_159
end Raw1184.F68
#print axioms Raw1184.F68.cross0_828_h0_159
