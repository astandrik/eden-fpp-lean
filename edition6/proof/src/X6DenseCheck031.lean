import X6Dense031F

namespace Raw1184.F31
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 75 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h75 : take 75 5 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h80 : take 80 6 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h86 : take 86 8 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h94 : take 94 13 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h75_86 : Raw1184.take 75 11 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 75) (n := 5) (m := 6) cross0_828_h75 cross0_828_h80
theorem cross0_828_h0_86 : Raw1184.take 0 86 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 75) (m := 11) cross0_828_h0 cross0_828_h75_86
theorem cross0_828_h94_159 : Raw1184.take 94 65 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 94) (n := 13) (m := 52) cross0_828_h94 cross0_828_h107
theorem cross0_828_h86_159 : Raw1184.take 86 73 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 86) (n := 8) (m := 65) cross0_828_h86 cross0_828_h94_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 86) (m := 73) cross0_828_h0_86 cross0_828_h86_159
end Raw1184.F31
#print axioms Raw1184.F31.cross0_828_h0_159
