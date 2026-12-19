import X6Dense094F

namespace Raw1184.F94
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 70 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h70 : take 70 7 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h77 : take 77 5 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h82 : take 82 8 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h90 : take 90 17 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h70_82 : Raw1184.take 70 12 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 70) (n := 7) (m := 5) cross0_828_h70 cross0_828_h77
theorem cross0_828_h0_82 : Raw1184.take 0 82 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 70) (m := 12) cross0_828_h0 cross0_828_h70_82
theorem cross0_828_h90_159 : Raw1184.take 90 69 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 90) (n := 17) (m := 52) cross0_828_h90 cross0_828_h107
theorem cross0_828_h82_159 : Raw1184.take 82 77 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 82) (n := 8) (m := 69) cross0_828_h82 cross0_828_h90_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 82) (m := 77) cross0_828_h0_82 cross0_828_h82_159
end Raw1184.F94
#print axioms Raw1184.F94.cross0_828_h0_159
