import X6Dense099F

namespace Raw1184.F99
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 72 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h72 : take 72 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h80 : take 80 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h86 : take 86 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h91 : take 91 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h98 : take 98 21 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h119 : take 119 40 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h72_86 : Raw1184.take 72 14 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 72) (n := 8) (m := 6) cross0_828_h72 cross0_828_h80
theorem cross0_828_h0_86 : Raw1184.take 0 86 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 14) cross0_828_h0 cross0_828_h72_86
theorem cross0_828_h86_98 : Raw1184.take 86 12 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 86) (n := 5) (m := 7) cross0_828_h86 cross0_828_h91
theorem cross0_828_h98_159 : Raw1184.take 98 61 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 98) (n := 21) (m := 40) cross0_828_h98 cross0_828_h119
theorem cross0_828_h86_159 : Raw1184.take 86 73 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 86) (n := 12) (m := 61) cross0_828_h86_98 cross0_828_h98_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 86) (m := 73) cross0_828_h0_86 cross0_828_h86_159
end Raw1184.F99
#print axioms Raw1184.F99.cross0_828_h0_159
