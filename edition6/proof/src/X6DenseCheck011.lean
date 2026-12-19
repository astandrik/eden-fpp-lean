import X6Dense011F

namespace Raw1184.F11
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 59 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h59 : take 59 6 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h65 : take 65 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h68 : take 68 4 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h75 : take 75 5 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h86 : take 86 4 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h90 : take 90 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h93 : take 93 3 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h96 : take 96 8 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h104 : take 104 15 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h119 : take 119 40 (entry.slotOK Stone.book 2) = true := by decide +kernel
theorem cross0_828_h59_68 : Raw1184.take 59 9 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 59) (n := 6) (m := 3) cross0_828_h59 cross0_828_h65
theorem cross0_828_h0_68 : Raw1184.take 0 68 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 59) (m := 9) cross0_828_h0 cross0_828_h59_68
theorem cross0_828_h68_75 : Raw1184.take 68 7 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 68) (n := 4) (m := 3) cross0_828_h68 cross0_828_h72
theorem cross0_828_h75_83 : Raw1184.take 75 8 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 75) (n := 5) (m := 3) cross0_828_h75 cross0_828_h80
theorem cross0_828_h68_83 : Raw1184.take 68 15 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 68) (n := 7) (m := 8) cross0_828_h68_75 cross0_828_h75_83
theorem cross0_828_h0_83 : Raw1184.take 0 83 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 15) cross0_828_h0_68 cross0_828_h68_83
theorem cross0_828_h86_93 : Raw1184.take 86 7 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 86) (n := 4) (m := 3) cross0_828_h86 cross0_828_h90
theorem cross0_828_h83_93 : Raw1184.take 83 10 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 7) cross0_828_h83 cross0_828_h86_93
theorem cross0_828_h93_104 : Raw1184.take 93 11 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 93) (n := 3) (m := 8) cross0_828_h93 cross0_828_h96
theorem cross0_828_h104_159 : Raw1184.take 104 55 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 104) (n := 15) (m := 40) cross0_828_h104 cross0_828_h119
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 93) (n := 11) (m := 55) cross0_828_h93_104 cross0_828_h104_159
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 83) (n := 10) (m := 66) cross0_828_h83_93 cross0_828_h93_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 2) = true :=
  Raw1184.join (a := 0) (n := 83) (m := 76) cross0_828_h0_83 cross0_828_h83_159
end Raw1184.F11
#print axioms Raw1184.F11.cross0_828_h0_159
