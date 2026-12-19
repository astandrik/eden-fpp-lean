import X6Dense087F

namespace Raw1184.F87
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 70 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h70 : take 70 6 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h76 : take 76 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h83 : take 83 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h91 : take 91 7 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h70_83 : Raw1184.take 70 13 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 70) (n := 6) (m := 7) cross0_828_h70 cross0_828_h76
theorem cross0_828_h0_83 : Raw1184.take 0 83 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 70) (m := 13) cross0_828_h0 cross0_828_h70_83
theorem cross0_828_h91_159 : Raw1184.take 91 68 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 91) (n := 7) (m := 61) cross0_828_h91 cross0_828_h98
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 83) (n := 8) (m := 68) cross0_828_h83 cross0_828_h91_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 83) (m := 76) cross0_828_h0_83 cross0_828_h83_159
end Raw1184.F87
#print axioms Raw1184.F87.cross0_828_h0_159
