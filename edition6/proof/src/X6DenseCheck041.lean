import X6Dense041F

namespace Raw1184.F41
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h68 : take 68 8 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h76 : take 76 5 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h81 : take 81 12 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h93 : take 93 66 (entry.slotOK Stone.book 7) = true := by decide +kernel
theorem cross0_828_h0_76 : Raw1184.take 0 76 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 8) cross0_828_h0 cross0_828_h68
theorem cross0_828_h81_159 : Raw1184.take 81 78 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 81) (n := 12) (m := 66) cross0_828_h81 cross0_828_h93
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 76) (n := 5) (m := 78) cross0_828_h76 cross0_828_h81_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 7) = true :=
  Raw1184.join (a := 0) (n := 76) (m := 83) cross0_828_h0_76 cross0_828_h76_159
end Raw1184.F41
#print axioms Raw1184.F41.cross0_828_h0_159
