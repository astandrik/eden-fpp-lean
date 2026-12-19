import X6Dense096F

namespace Raw1184.F96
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
theorem cross0_828_h45 : take 45 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h48 : take 48 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h51 : take 51 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h54 : take 54 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h59 : take 59 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65 : take 65 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h70 : take 70 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h73 : take 73 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h77 : take 77 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h84 : take 84 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h88 : take 88 16 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h104 : take 104 55 (entry.slotOK Stone.book 1) = true := by decide +kernel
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
theorem cross0_828_h45_51 : Raw1184.take 45 6 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 45) (n := 3) (m := 3) cross0_828_h45 cross0_828_h48
theorem cross0_828_h42_51 : Raw1184.take 42 9 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 42) (n := 3) (m := 6) cross0_828_h42 cross0_828_h45_51
theorem cross0_828_h51_59 : Raw1184.take 51 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 51) (n := 3) (m := 5) cross0_828_h51 cross0_828_h54
theorem cross0_828_h59_70 : Raw1184.take 59 11 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 59) (n := 6) (m := 5) cross0_828_h59 cross0_828_h65
theorem cross0_828_h51_70 : Raw1184.take 51 19 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 51) (n := 8) (m := 11) cross0_828_h51_59 cross0_828_h59_70
theorem cross0_828_h42_70 : Raw1184.take 42 28 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 42) (n := 9) (m := 19) cross0_828_h42_51 cross0_828_h51_70
theorem cross0_828_h73_80 : Raw1184.take 73 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 73) (n := 4) (m := 3) cross0_828_h73 cross0_828_h77
theorem cross0_828_h70_80 : Raw1184.take 70 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 70) (n := 3) (m := 7) cross0_828_h70 cross0_828_h73_80
theorem cross0_828_h80_88 : Raw1184.take 80 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 4) (m := 4) cross0_828_h80 cross0_828_h84
theorem cross0_828_h88_159 : Raw1184.take 88 71 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 88) (n := 16) (m := 55) cross0_828_h88 cross0_828_h104
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 8) (m := 71) cross0_828_h80_88 cross0_828_h88_159
theorem cross0_828_h70_159 : Raw1184.take 70 89 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 70) (n := 10) (m := 79) cross0_828_h70_80 cross0_828_h80_159
theorem cross0_828_h42_159 : Raw1184.take 42 117 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 42) (n := 28) (m := 89) cross0_828_h42_70 cross0_828_h70_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 42) (m := 117) cross0_828_h0_42 cross0_828_h42_159
end Raw1184.F96
#print axioms Raw1184.F96.cross0_828_h0_159
