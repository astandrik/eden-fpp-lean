import X6Dense151F

namespace Raw1184.F151
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 67 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h67 : take 67 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h72 : take 72 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h77 : take 77 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h85 : take 85 12 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h97 : take 97 62 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h67_77 : Raw1184.take 67 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 67) (n := 5) (m := 5) cross0_828_h67 cross0_828_h72
theorem cross0_828_h0_77 : Raw1184.take 0 77 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 67) (m := 10) cross0_828_h0 cross0_828_h67_77
theorem cross0_828_h85_159 : Raw1184.take 85 74 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 85) (n := 12) (m := 62) cross0_828_h85 cross0_828_h97
theorem cross0_828_h77_159 : Raw1184.take 77 82 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 77) (n := 8) (m := 74) cross0_828_h77 cross0_828_h85_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 77) (m := 82) cross0_828_h0_77 cross0_828_h77_159
end Raw1184.F151
#print axioms Raw1184.F151.cross0_828_h0_159
