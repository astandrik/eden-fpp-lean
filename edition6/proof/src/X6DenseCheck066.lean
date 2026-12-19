import X6Dense066F

namespace Raw1184.F66
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 72 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h72 : take 72 7 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h79 : take 79 6 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h85 : take 85 19 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h104 : take 104 55 (entry.slotOK Stone.book 6) = true := by decide +kernel
theorem cross0_828_h0_79 : Raw1184.take 0 79 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 7) cross0_828_h0 cross0_828_h72
theorem cross0_828_h85_159 : Raw1184.take 85 74 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 85) (n := 19) (m := 55) cross0_828_h85 cross0_828_h104
theorem cross0_828_h79_159 : Raw1184.take 79 80 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 79) (n := 6) (m := 74) cross0_828_h79 cross0_828_h85_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 6) = true :=
  Raw1184.join (a := 0) (n := 79) (m := 80) cross0_828_h0_79 cross0_828_h79_159
end Raw1184.F66
#print axioms Raw1184.F66.cross0_828_h0_159
