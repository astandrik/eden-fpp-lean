import X6Dense016F

namespace Raw1184.F16
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h3 : take 3 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h6 : take 6 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h9 : take 9 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h12 : take 12 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h15 : take 15 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h18 : take 18 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h21 : take 21 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h24 : take 24 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h27 : take 27 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h30 : take 30 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h33 : take 33 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h36 : take 36 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h39 : take 39 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h42 : take 42 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h45 : take 45 11 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h56 : take 56 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h62 : take 62 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h67 : take 67 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h70 : take 70 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h73 : take 73 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h76 : take 76 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h81 : take 81 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h84 : take 84 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h87 : take 87 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h91 : take 91 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h95 : take 95 12 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h3_9 : Raw1184.take 3 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 3) (n := 3) (m := 3) cross0_828_h3 cross0_828_h6
theorem cross0_828_h0_9 : Raw1184.take 0 9 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 3) (m := 6) cross0_828_h0 cross0_828_h3_9
theorem cross0_828_h9_15 : Raw1184.take 9 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 9) (n := 3) (m := 3) cross0_828_h9 cross0_828_h12
theorem cross0_828_h15_21 : Raw1184.take 15 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 15) (n := 3) (m := 3) cross0_828_h15 cross0_828_h18
theorem cross0_828_h9_21 : Raw1184.take 9 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 9) (n := 6) (m := 6) cross0_828_h9_15 cross0_828_h15_21
theorem cross0_828_h0_21 : Raw1184.take 0 21 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 9) (m := 12) cross0_828_h0_9 cross0_828_h9_21
theorem cross0_828_h24_30 : Raw1184.take 24 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 24) (n := 3) (m := 3) cross0_828_h24 cross0_828_h27
theorem cross0_828_h21_30 : Raw1184.take 21 9 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 21) (n := 3) (m := 6) cross0_828_h21 cross0_828_h24_30
theorem cross0_828_h30_36 : Raw1184.take 30 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 30) (n := 3) (m := 3) cross0_828_h30 cross0_828_h33
theorem cross0_828_h36_42 : Raw1184.take 36 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 36) (n := 3) (m := 3) cross0_828_h36 cross0_828_h39
theorem cross0_828_h30_42 : Raw1184.take 30 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 30) (n := 6) (m := 6) cross0_828_h30_36 cross0_828_h36_42
theorem cross0_828_h21_42 : Raw1184.take 21 21 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 21) (n := 9) (m := 12) cross0_828_h21_30 cross0_828_h30_42
theorem cross0_828_h0_42 : Raw1184.take 0 42 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 21) (m := 21) cross0_828_h0_21 cross0_828_h21_42
theorem cross0_828_h45_62 : Raw1184.take 45 17 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 45) (n := 11) (m := 6) cross0_828_h45 cross0_828_h56
theorem cross0_828_h42_62 : Raw1184.take 42 20 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 42) (n := 3) (m := 17) cross0_828_h42 cross0_828_h45_62
theorem cross0_828_h62_70 : Raw1184.take 62 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 62) (n := 5) (m := 3) cross0_828_h62 cross0_828_h67
theorem cross0_828_h70_76 : Raw1184.take 70 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 70) (n := 3) (m := 3) cross0_828_h70 cross0_828_h73
theorem cross0_828_h62_76 : Raw1184.take 62 14 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 62) (n := 8) (m := 6) cross0_828_h62_70 cross0_828_h70_76
theorem cross0_828_h42_76 : Raw1184.take 42 34 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 42) (n := 20) (m := 14) cross0_828_h42_62 cross0_828_h62_76
theorem cross0_828_h81_87 : Raw1184.take 81 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 81) (n := 3) (m := 3) cross0_828_h81 cross0_828_h84
theorem cross0_828_h76_87 : Raw1184.take 76 11 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 76) (n := 5) (m := 6) cross0_828_h76 cross0_828_h81_87
theorem cross0_828_h87_95 : Raw1184.take 87 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 87) (n := 4) (m := 4) cross0_828_h87 cross0_828_h91
theorem cross0_828_h95_159 : Raw1184.take 95 64 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 95) (n := 12) (m := 52) cross0_828_h95 cross0_828_h107
theorem cross0_828_h87_159 : Raw1184.take 87 72 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 87) (n := 8) (m := 64) cross0_828_h87_95 cross0_828_h95_159
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 76) (n := 11) (m := 72) cross0_828_h76_87 cross0_828_h87_159
theorem cross0_828_h42_159 : Raw1184.take 42 117 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 42) (n := 34) (m := 83) cross0_828_h42_76 cross0_828_h76_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 42) (m := 117) cross0_828_h0_42 cross0_828_h42_159
end Raw1184.F16
#print axioms Raw1184.F16.cross0_828_h0_159
