import X6Dense023F

namespace Raw1184.F23
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65 : take 65 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h69 : take 69 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h75 : take 75 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h86 : take 86 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h90 : take 90 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h93 : take 93 8 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h101 : take 101 12 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h113 : take 113 46 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65_72 : Raw1184.take 65 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 65) (n := 4) (m := 3) cross0_828_h65 cross0_828_h69
theorem cross0_828_h0_72 : Raw1184.take 0 72 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 7) cross0_828_h0 cross0_828_h65_72
theorem cross0_828_h75_83 : Raw1184.take 75 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 75) (n := 5) (m := 3) cross0_828_h75 cross0_828_h80
theorem cross0_828_h72_83 : Raw1184.take 72 11 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 3) (m := 8) cross0_828_h72 cross0_828_h75_83
theorem cross0_828_h0_83 : Raw1184.take 0 83 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 11) cross0_828_h0_72 cross0_828_h72_83
theorem cross0_828_h86_93 : Raw1184.take 86 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 86) (n := 4) (m := 3) cross0_828_h86 cross0_828_h90
theorem cross0_828_h83_93 : Raw1184.take 83 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 7) cross0_828_h83 cross0_828_h86_93
theorem cross0_828_h101_159 : Raw1184.take 101 58 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 101) (n := 12) (m := 46) cross0_828_h101 cross0_828_h113
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 93) (n := 8) (m := 58) cross0_828_h93 cross0_828_h101_159
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 10) (m := 66) cross0_828_h83_93 cross0_828_h93_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 83) (m := 76) cross0_828_h0_83 cross0_828_h83_159
end Raw1184.F23
#print axioms Raw1184.F23.cross0_828_h0_159
