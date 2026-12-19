import X6Dense018F

namespace Raw1184.F18
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 62 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h62 : take 62 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h68 : take 68 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h75 : take 75 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h86 : take 86 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h91 : take 91 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h95 : take 95 12 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_68 : Raw1184.take 0 68 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 62) (m := 6) cross0_828_h0 cross0_828_h62
theorem cross0_828_h72_80 : Raw1184.take 72 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 3) (m := 5) cross0_828_h72 cross0_828_h75
theorem cross0_828_h68_80 : Raw1184.take 68 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 68) (n := 4) (m := 8) cross0_828_h68 cross0_828_h72_80
theorem cross0_828_h0_80 : Raw1184.take 0 80 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 12) cross0_828_h0_68 cross0_828_h68_80
theorem cross0_828_h83_91 : Raw1184.take 83 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 5) cross0_828_h83 cross0_828_h86
theorem cross0_828_h80_91 : Raw1184.take 80 11 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 3) (m := 8) cross0_828_h80 cross0_828_h83_91
theorem cross0_828_h95_159 : Raw1184.take 95 64 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 95) (n := 12) (m := 52) cross0_828_h95 cross0_828_h107
theorem cross0_828_h91_159 : Raw1184.take 91 68 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 91) (n := 4) (m := 64) cross0_828_h91 cross0_828_h95_159
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 11) (m := 68) cross0_828_h80_91 cross0_828_h91_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 80) (m := 79) cross0_828_h0_80 cross0_828_h80_159
end Raw1184.F18
#print axioms Raw1184.F18.cross0_828_h0_159
