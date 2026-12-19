import X6Dense048F

namespace Raw1184.F48
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 62 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h62 : take 62 4 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h66 : take 66 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h69 : take 69 4 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h73 : take 73 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h78 : take 78 4 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h82 : take 82 4 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h86 : take 86 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h89 : take 89 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h92 : take 92 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h98 : take 98 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h101 : take 101 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h62_69 : Raw1184.take 62 7 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 62) (n := 4) (m := 3) cross0_828_h62 cross0_828_h66
theorem cross0_828_h0_69 : Raw1184.take 0 69 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 62) (m := 7) cross0_828_h0 cross0_828_h62_69
theorem cross0_828_h73_82 : Raw1184.take 73 9 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 73) (n := 5) (m := 4) cross0_828_h73 cross0_828_h78
theorem cross0_828_h69_82 : Raw1184.take 69 13 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 69) (n := 4) (m := 9) cross0_828_h69 cross0_828_h73_82
theorem cross0_828_h0_82 : Raw1184.take 0 82 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 69) (m := 13) cross0_828_h0_69 cross0_828_h69_82
theorem cross0_828_h86_92 : Raw1184.take 86 6 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 86) (n := 3) (m := 3) cross0_828_h86 cross0_828_h89
theorem cross0_828_h82_92 : Raw1184.take 82 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 82) (n := 4) (m := 6) cross0_828_h82 cross0_828_h86_92
theorem cross0_828_h92_101 : Raw1184.take 92 9 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 92) (n := 6) (m := 3) cross0_828_h92 cross0_828_h98
theorem cross0_828_h101_159 : Raw1184.take 101 58 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 101) (n := 6) (m := 52) cross0_828_h101 cross0_828_h107
theorem cross0_828_h92_159 : Raw1184.take 92 67 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 92) (n := 9) (m := 58) cross0_828_h92_101 cross0_828_h101_159
theorem cross0_828_h82_159 : Raw1184.take 82 77 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 82) (n := 10) (m := 67) cross0_828_h82_92 cross0_828_h92_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 82) (m := 77) cross0_828_h0_82 cross0_828_h82_159
end Raw1184.F48
#print axioms Raw1184.F48.cross0_828_h0_159
