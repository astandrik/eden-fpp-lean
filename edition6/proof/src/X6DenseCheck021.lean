import X6Dense021F

namespace Raw1184.F21
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h68 : take 68 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h75 : take 75 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h79 : take 79 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h82 : take 82 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h85 : take 85 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h89 : take 89 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h92 : take 92 9 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h101 : take 101 58 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_72 : Raw1184.take 0 72 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 4) cross0_828_h0 cross0_828_h68
theorem cross0_828_h75_82 : Raw1184.take 75 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 75) (n := 4) (m := 3) cross0_828_h75 cross0_828_h79
theorem cross0_828_h72_82 : Raw1184.take 72 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 3) (m := 7) cross0_828_h72 cross0_828_h75_82
theorem cross0_828_h0_82 : Raw1184.take 0 82 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 10) cross0_828_h0_72 cross0_828_h72_82
theorem cross0_828_h82_89 : Raw1184.take 82 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 82) (n := 3) (m := 4) cross0_828_h82 cross0_828_h85
theorem cross0_828_h92_159 : Raw1184.take 92 67 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 92) (n := 9) (m := 58) cross0_828_h92 cross0_828_h101
theorem cross0_828_h89_159 : Raw1184.take 89 70 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 89) (n := 3) (m := 67) cross0_828_h89 cross0_828_h92_159
theorem cross0_828_h82_159 : Raw1184.take 82 77 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 82) (n := 7) (m := 70) cross0_828_h82_89 cross0_828_h89_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 82) (m := 77) cross0_828_h0_82 cross0_828_h82_159
end Raw1184.F21
#print axioms Raw1184.F21.cross0_828_h0_159
