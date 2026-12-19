import X6Dense140F

namespace Raw1184.F140
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 72 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h78 : take 78 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h84 : take 84 9 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h93 : take 93 20 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h113 : take 113 46 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72_84 : Raw1184.take 72 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 6) (m := 6) cross0_828_h72 cross0_828_h78
theorem cross0_828_h0_84 : Raw1184.take 0 84 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 12) cross0_828_h0 cross0_828_h72_84
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 93) (n := 20) (m := 46) cross0_828_h93 cross0_828_h113
theorem cross0_828_h84_159 : Raw1184.take 84 75 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 84) (n := 9) (m := 66) cross0_828_h84 cross0_828_h93_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 84) (m := 75) cross0_828_h0_84 cross0_828_h84_159
end Raw1184.F140
#print axioms Raw1184.F140.cross0_828_h0_159
