import X6Dense130F

namespace Raw1184.F130
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h68 : take 68 5 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h73 : take 73 4 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h77 : take 77 5 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h82 : take 82 3 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h85 : take 85 4 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h89 : take 89 3 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h92 : take 92 4 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h96 : take 96 11 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h107 : take 107 12 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h119 : take 119 40 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h0_73 : Raw1184.take 0 73 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 5) cross0_828_h0 cross0_828_h68
theorem cross0_828_h77_85 : Raw1184.take 77 8 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 77) (n := 5) (m := 3) cross0_828_h77 cross0_828_h82
theorem cross0_828_h73_85 : Raw1184.take 73 12 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 73) (n := 4) (m := 8) cross0_828_h73 cross0_828_h77_85
theorem cross0_828_h0_85 : Raw1184.take 0 85 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 12) cross0_828_h0_73 cross0_828_h73_85
theorem cross0_828_h89_96 : Raw1184.take 89 7 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 89) (n := 3) (m := 4) cross0_828_h89 cross0_828_h92
theorem cross0_828_h85_96 : Raw1184.take 85 11 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 85) (n := 4) (m := 7) cross0_828_h85 cross0_828_h89_96
theorem cross0_828_h107_159 : Raw1184.take 107 52 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 107) (n := 12) (m := 40) cross0_828_h107 cross0_828_h119
theorem cross0_828_h96_159 : Raw1184.take 96 63 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 96) (n := 11) (m := 52) cross0_828_h96 cross0_828_h107_159
theorem cross0_828_h85_159 : Raw1184.take 85 74 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 85) (n := 11) (m := 63) cross0_828_h85_96 cross0_828_h96_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 85) (m := 74) cross0_828_h0_85 cross0_828_h85_159
end Raw1184.F130
#print axioms Raw1184.F130.cross0_828_h0_159
