import X6Dense020F

namespace Raw1184.F20
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65 : take 65 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h70 : take 70 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h73 : take 73 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h76 : take 76 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h86 : take 86 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h90 : take 90 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h93 : take 93 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h100 : take 100 13 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h113 : take 113 46 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65_73 : Raw1184.take 65 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 65) (n := 5) (m := 3) cross0_828_h65 cross0_828_h70
theorem cross0_828_h0_73 : Raw1184.take 0 73 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 8) cross0_828_h0 cross0_828_h65_73
theorem cross0_828_h76_83 : Raw1184.take 76 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 76) (n := 4) (m := 3) cross0_828_h76 cross0_828_h80
theorem cross0_828_h73_83 : Raw1184.take 73 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 73) (n := 3) (m := 7) cross0_828_h73 cross0_828_h76_83
theorem cross0_828_h0_83 : Raw1184.take 0 83 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 10) cross0_828_h0_73 cross0_828_h73_83
theorem cross0_828_h86_93 : Raw1184.take 86 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 86) (n := 4) (m := 3) cross0_828_h86 cross0_828_h90
theorem cross0_828_h83_93 : Raw1184.take 83 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 7) cross0_828_h83 cross0_828_h86_93
theorem cross0_828_h100_159 : Raw1184.take 100 59 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 100) (n := 13) (m := 46) cross0_828_h100 cross0_828_h113
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 93) (n := 7) (m := 59) cross0_828_h93 cross0_828_h100_159
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 10) (m := 66) cross0_828_h83_93 cross0_828_h93_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 83) (m := 76) cross0_828_h0_83 cross0_828_h83_159
end Raw1184.F20
#print axioms Raw1184.F20.cross0_828_h0_159
