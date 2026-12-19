import X6Dense162F

namespace Raw1184.F162
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 62 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h62 : take 62 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h68 : take 68 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h74 : take 74 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h81 : take 81 17 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h62_74 : Raw1184.take 62 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 62) (n := 6) (m := 6) cross0_828_h62 cross0_828_h68
theorem cross0_828_h0_74 : Raw1184.take 0 74 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 62) (m := 12) cross0_828_h0 cross0_828_h62_74
theorem cross0_828_h81_159 : Raw1184.take 81 78 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 81) (n := 17) (m := 61) cross0_828_h81 cross0_828_h98
theorem cross0_828_h74_159 : Raw1184.take 74 85 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 74) (n := 7) (m := 78) cross0_828_h74 cross0_828_h81_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 74) (m := 85) cross0_828_h0_74 cross0_828_h74_159
end Raw1184.F162
#print axioms Raw1184.F162.cross0_828_h0_159
