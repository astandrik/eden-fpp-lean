import X6Dense164F

namespace Raw1184.F164
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 42 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h42 : take 42 12 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h54 : take 54 9 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h63 : take 63 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h70 : take 70 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h77 : take 77 82 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h42_63 : Raw1184.take 42 21 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 42) (n := 12) (m := 9) cross0_828_h42 cross0_828_h54
theorem cross0_828_h0_63 : Raw1184.take 0 63 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 42) (m := 21) cross0_828_h0 cross0_828_h42_63
theorem cross0_828_h70_159 : Raw1184.take 70 89 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 70) (n := 7) (m := 82) cross0_828_h70 cross0_828_h77
theorem cross0_828_h63_159 : Raw1184.take 63 96 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 63) (n := 7) (m := 89) cross0_828_h63 cross0_828_h70_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 63) (m := 96) cross0_828_h0_63 cross0_828_h63_159
end Raw1184.F164
#print axioms Raw1184.F164.cross0_828_h0_159
