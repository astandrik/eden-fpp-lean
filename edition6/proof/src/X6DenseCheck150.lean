import X6Dense150F

namespace Raw1184.F150
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 73 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h73 : take 73 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h78 : take 78 12 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h90 : take 90 69 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h0_78 : Raw1184.take 0 78 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 5) cross0_828_h0 cross0_828_h73
theorem cross0_828_h78_159 : Raw1184.take 78 81 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 78) (n := 12) (m := 69) cross0_828_h78 cross0_828_h90
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 78) (m := 81) cross0_828_h0_78 cross0_828_h78_159
end Raw1184.F150
#print axioms Raw1184.F150.cross0_828_h0_159
