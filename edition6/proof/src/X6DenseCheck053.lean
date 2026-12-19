import X6Dense053F

namespace Raw1184.F53
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h65 : take 65 4 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h69 : take 69 3 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h72 : take 72 5 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h77 : take 77 3 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h86 : take 86 12 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 4) = true := by decide +kernel
theorem cross0_828_h0_69 : Raw1184.take 0 69 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 4) cross0_828_h0 cross0_828_h65
theorem cross0_828_h69_77 : Raw1184.take 69 8 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 69) (n := 3) (m := 5) cross0_828_h69 cross0_828_h72
theorem cross0_828_h0_77 : Raw1184.take 0 77 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 0) (n := 69) (m := 8) cross0_828_h0_69 cross0_828_h69_77
theorem cross0_828_h77_83 : Raw1184.take 77 6 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 77) (n := 3) (m := 3) cross0_828_h77 cross0_828_h80
theorem cross0_828_h86_159 : Raw1184.take 86 73 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 86) (n := 12) (m := 61) cross0_828_h86 cross0_828_h98
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 73) cross0_828_h83 cross0_828_h86_159
theorem cross0_828_h77_159 : Raw1184.take 77 82 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 77) (n := 6) (m := 76) cross0_828_h77_83 cross0_828_h83_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 4) = true :=
  Raw1184.join (a := 0) (n := 77) (m := 82) cross0_828_h0_77 cross0_828_h77_159
end Raw1184.F53
#print axioms Raw1184.F53.cross0_828_h0_159
