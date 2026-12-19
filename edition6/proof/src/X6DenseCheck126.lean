import X6Dense126F

namespace Raw1184.F126
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h65 : take 65 6 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h71 : take 71 5 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h76 : take 76 5 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h81 : take 81 3 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h84 : take 84 3 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h87 : take 87 4 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h91 : take 91 3 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h94 : take 94 10 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h104 : take 104 12 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h116 : take 116 43 (entry.slotOK Stone.book 3) = true := by decide +kernel
theorem cross0_828_h0_71 : Raw1184.take 0 71 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 6) cross0_828_h0 cross0_828_h65
theorem cross0_828_h76_84 : Raw1184.take 76 8 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 76) (n := 5) (m := 3) cross0_828_h76 cross0_828_h81
theorem cross0_828_h71_84 : Raw1184.take 71 13 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 71) (n := 5) (m := 8) cross0_828_h71 cross0_828_h76_84
theorem cross0_828_h0_84 : Raw1184.take 0 84 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 71) (m := 13) cross0_828_h0_71 cross0_828_h71_84
theorem cross0_828_h87_94 : Raw1184.take 87 7 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 87) (n := 4) (m := 3) cross0_828_h87 cross0_828_h91
theorem cross0_828_h84_94 : Raw1184.take 84 10 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 84) (n := 3) (m := 7) cross0_828_h84 cross0_828_h87_94
theorem cross0_828_h104_159 : Raw1184.take 104 55 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 104) (n := 12) (m := 43) cross0_828_h104 cross0_828_h116
theorem cross0_828_h94_159 : Raw1184.take 94 65 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 94) (n := 10) (m := 55) cross0_828_h94 cross0_828_h104_159
theorem cross0_828_h84_159 : Raw1184.take 84 75 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 84) (n := 10) (m := 65) cross0_828_h84_94 cross0_828_h94_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 3) = true :=
  Raw1184.join (a := 0) (n := 84) (m := 75) cross0_828_h0_84 cross0_828_h84_159
end Raw1184.F126
#print axioms Raw1184.F126.cross0_828_h0_159
