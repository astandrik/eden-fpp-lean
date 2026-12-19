import X6Dense072F

namespace Raw1184.F72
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
theorem cross0_828_h45 : take 45 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h50 : take 50 16 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h66 : take 66 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h77 : take 77 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h84 : take 84 9 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h93 : take 93 17 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h110 : take 110 49 (entry.slotOK Stone.book 1) = true := by decide +kernel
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
theorem cross0_828_h40_50 : Raw1184.take 40 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 5) (m := 5) cross0_828_h40 cross0_828_h45
theorem cross0_828_h50_72 : Raw1184.take 50 22 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 50) (n := 16) (m := 6) cross0_828_h50 cross0_828_h66
theorem cross0_828_h40_72 : Raw1184.take 40 32 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 10) (m := 22) cross0_828_h40_50 cross0_828_h50_72
theorem cross0_828_h72_84 : Raw1184.take 72 12 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 5) (m := 7) cross0_828_h72 cross0_828_h77
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 93) (n := 17) (m := 49) cross0_828_h93 cross0_828_h110
theorem cross0_828_h84_159 : Raw1184.take 84 75 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 84) (n := 9) (m := 66) cross0_828_h84 cross0_828_h93_159
theorem cross0_828_h72_159 : Raw1184.take 72 87 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 12) (m := 75) cross0_828_h72_84 cross0_828_h84_159
theorem cross0_828_h40_159 : Raw1184.take 40 119 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 40) (n := 32) (m := 87) cross0_828_h40_72 cross0_828_h72_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 40) (m := 119) cross0_828_h0_40 cross0_828_h40_159
end Raw1184.F72
#print axioms Raw1184.F72.cross0_828_h0_159
