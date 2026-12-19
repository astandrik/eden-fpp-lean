import X6Dense073F

namespace Raw1184.F73
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 67 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h67 : take 67 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h70 : take 70 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h73 : take 73 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h77 : take 77 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h86 : take 86 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h89 : take 89 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h93 : take 93 11 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h104 : take 104 55 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_70 : Raw1184.take 0 70 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 67) (m := 3) cross0_828_h0 cross0_828_h67
theorem cross0_828_h73_80 : Raw1184.take 73 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 73) (n := 4) (m := 3) cross0_828_h73 cross0_828_h77
theorem cross0_828_h70_80 : Raw1184.take 70 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 70) (n := 3) (m := 7) cross0_828_h70 cross0_828_h73_80
theorem cross0_828_h0_80 : Raw1184.take 0 80 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 70) (m := 10) cross0_828_h0_70 cross0_828_h70_80
theorem cross0_828_h83_89 : Raw1184.take 83 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 3) cross0_828_h83 cross0_828_h86
theorem cross0_828_h80_89 : Raw1184.take 80 9 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 3) (m := 6) cross0_828_h80 cross0_828_h83_89
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 93) (n := 11) (m := 55) cross0_828_h93 cross0_828_h104
theorem cross0_828_h89_159 : Raw1184.take 89 70 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 89) (n := 4) (m := 66) cross0_828_h89 cross0_828_h93_159
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 9) (m := 70) cross0_828_h80_89 cross0_828_h89_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 80) (m := 79) cross0_828_h0_80 cross0_828_h80_159
end Raw1184.F73
#print axioms Raw1184.F73.cross0_828_h0_159
