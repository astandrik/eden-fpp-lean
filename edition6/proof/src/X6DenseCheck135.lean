import X6Dense135F

namespace Raw1184.F135
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 59 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h59 : take 59 4 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h63 : take 63 4 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h67 : take 67 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h70 : take 70 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h73 : take 73 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h76 : take 76 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h81 : take 81 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h84 : take 84 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h87 : take 87 4 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h91 : take 91 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h94 : take 94 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h100 : take 100 13 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h113 : take 113 46 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h59_67 : Raw1184.take 59 8 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 59) (n := 4) (m := 4) cross0_828_h59 cross0_828_h63
theorem cross0_828_h0_67 : Raw1184.take 0 67 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 59) (m := 8) cross0_828_h0 cross0_828_h59_67
theorem cross0_828_h67_73 : Raw1184.take 67 6 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 67) (n := 3) (m := 3) cross0_828_h67 cross0_828_h70
theorem cross0_828_h73_81 : Raw1184.take 73 8 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 73) (n := 3) (m := 5) cross0_828_h73 cross0_828_h76
theorem cross0_828_h67_81 : Raw1184.take 67 14 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 67) (n := 6) (m := 8) cross0_828_h67_73 cross0_828_h73_81
theorem cross0_828_h0_81 : Raw1184.take 0 81 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 67) (m := 14) cross0_828_h0_67 cross0_828_h67_81
theorem cross0_828_h84_91 : Raw1184.take 84 7 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 84) (n := 3) (m := 4) cross0_828_h84 cross0_828_h87
theorem cross0_828_h81_91 : Raw1184.take 81 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 81) (n := 3) (m := 7) cross0_828_h81 cross0_828_h84_91
theorem cross0_828_h91_100 : Raw1184.take 91 9 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 91) (n := 3) (m := 6) cross0_828_h91 cross0_828_h94
theorem cross0_828_h100_159 : Raw1184.take 100 59 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 100) (n := 13) (m := 46) cross0_828_h100 cross0_828_h113
theorem cross0_828_h91_159 : Raw1184.take 91 68 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 91) (n := 9) (m := 59) cross0_828_h91_100 cross0_828_h100_159
theorem cross0_828_h81_159 : Raw1184.take 81 78 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 81) (n := 10) (m := 68) cross0_828_h81_91 cross0_828_h91_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 81) (m := 78) cross0_828_h0_81 cross0_828_h81_159
end Raw1184.F135
#print axioms Raw1184.F135.cross0_828_h0_159
