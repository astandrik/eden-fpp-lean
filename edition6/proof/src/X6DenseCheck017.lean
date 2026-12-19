import X6Dense017F

namespace Raw1184.F17
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h5 : take 5 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h10 : take 10 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h15 : take 15 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h20 : take 20 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h25 : take 25 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h30 : take 30 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h35 : take 35 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h40 : take 40 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h45 : take 45 18 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h63 : take 63 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h70 : take 70 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h75 : take 75 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h81 : take 81 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h87 : take 87 11 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_10 : Raw1184.take 0 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 5) (m := 5) cross0_828_h0 cross0_828_h5
theorem cross0_828_h10_20 : Raw1184.take 10 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 10) (n := 5) (m := 5) cross0_828_h10 cross0_828_h15
theorem cross0_828_h0_20 : Raw1184.take 0 20 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 10) (m := 10) cross0_828_h0_10 cross0_828_h10_20
theorem cross0_828_h20_30 : Raw1184.take 20 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 20) (n := 5) (m := 5) cross0_828_h20 cross0_828_h25
theorem cross0_828_h30_40 : Raw1184.take 30 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 30) (n := 5) (m := 5) cross0_828_h30 cross0_828_h35
theorem cross0_828_h20_40 : Raw1184.take 20 20 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 20) (n := 10) (m := 10) cross0_828_h20_30 cross0_828_h30_40
theorem cross0_828_h0_40 : Raw1184.take 0 40 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 20) (m := 20) cross0_828_h0_20 cross0_828_h20_40
theorem cross0_828_h40_63 : Raw1184.take 40 23 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 5) (m := 18) cross0_828_h40 cross0_828_h45
theorem cross0_828_h63_75 : Raw1184.take 63 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 63) (n := 7) (m := 5) cross0_828_h63 cross0_828_h70
theorem cross0_828_h40_75 : Raw1184.take 40 35 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 23) (m := 12) cross0_828_h40_63 cross0_828_h63_75
theorem cross0_828_h75_87 : Raw1184.take 75 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 75) (n := 6) (m := 6) cross0_828_h75 cross0_828_h81
theorem cross0_828_h87_159 : Raw1184.take 87 72 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 87) (n := 11) (m := 61) cross0_828_h87 cross0_828_h98
theorem cross0_828_h75_159 : Raw1184.take 75 84 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 75) (n := 12) (m := 72) cross0_828_h75_87 cross0_828_h87_159
theorem cross0_828_h40_159 : Raw1184.take 40 119 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 35) (m := 84) cross0_828_h40_75 cross0_828_h75_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 40) (m := 119) cross0_828_h0_40 cross0_828_h40_159
end Raw1184.F17
#print axioms Raw1184.F17.cross0_828_h0_159
