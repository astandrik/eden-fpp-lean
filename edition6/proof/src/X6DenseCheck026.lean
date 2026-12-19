import X6Dense026F

namespace Raw1184.F26
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 68 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h68 : take 68 5 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h73 : take 73 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h76 : take 76 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h79 : take 79 4 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h83 : take 83 4 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h87 : take 87 5 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h92 : take 92 4 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h96 : take 96 20 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h116 : take 116 43 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h0_73 : Raw1184.take 0 73 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 5) cross0_828_h0 cross0_828_h68
theorem cross0_828_h76_83 : Raw1184.take 76 7 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 76) (n := 3) (m := 4) cross0_828_h76 cross0_828_h79
theorem cross0_828_h73_83 : Raw1184.take 73 10 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 73) (n := 3) (m := 7) cross0_828_h73 cross0_828_h76_83
theorem cross0_828_h0_83 : Raw1184.take 0 83 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 10) cross0_828_h0_73 cross0_828_h73_83
theorem cross0_828_h83_92 : Raw1184.take 83 9 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 83) (n := 4) (m := 5) cross0_828_h83 cross0_828_h87
theorem cross0_828_h96_159 : Raw1184.take 96 63 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 96) (n := 20) (m := 43) cross0_828_h96 cross0_828_h116
theorem cross0_828_h92_159 : Raw1184.take 92 67 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 92) (n := 4) (m := 63) cross0_828_h92 cross0_828_h96_159
theorem cross0_828_h83_159 : Raw1184.take 83 76 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 83) (n := 9) (m := 67) cross0_828_h83_92 cross0_828_h92_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 83) (m := 76) cross0_828_h0_83 cross0_828_h83_159
end Raw1184.F26
#print axioms Raw1184.F26.cross0_828_h0_159
