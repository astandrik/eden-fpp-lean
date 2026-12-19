import X6Dense058F

namespace Raw1184.F58
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 63 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h63 : take 63 4 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h67 : take 67 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h70 : take 70 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h73 : take 73 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h76 : take 76 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h79 : take 79 5 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h84 : take 84 3 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h87 : take 87 11 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h98 : take 98 9 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h107 : take 107 52 (entry.slotOK Stone.book 12) = true := by decide +kernel
theorem cross0_828_h0_67 : Raw1184.take 0 67 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 63) (m := 4) cross0_828_h0 cross0_828_h63
theorem cross0_828_h70_76 : Raw1184.take 70 6 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 70) (n := 3) (m := 3) cross0_828_h70 cross0_828_h73
theorem cross0_828_h67_76 : Raw1184.take 67 9 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 67) (n := 3) (m := 6) cross0_828_h67 cross0_828_h70_76
theorem cross0_828_h0_76 : Raw1184.take 0 76 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 67) (m := 9) cross0_828_h0_67 cross0_828_h67_76
theorem cross0_828_h79_87 : Raw1184.take 79 8 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 79) (n := 5) (m := 3) cross0_828_h79 cross0_828_h84
theorem cross0_828_h76_87 : Raw1184.take 76 11 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 76) (n := 3) (m := 8) cross0_828_h76 cross0_828_h79_87
theorem cross0_828_h98_159 : Raw1184.take 98 61 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 98) (n := 9) (m := 52) cross0_828_h98 cross0_828_h107
theorem cross0_828_h87_159 : Raw1184.take 87 72 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 87) (n := 11) (m := 61) cross0_828_h87 cross0_828_h98_159
theorem cross0_828_h76_159 : Raw1184.take 76 83 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 76) (n := 11) (m := 72) cross0_828_h76_87 cross0_828_h87_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 12) = true :=
  Raw1184.join (a := 0) (n := 76) (m := 83) cross0_828_h0_76 cross0_828_h76_159
end Raw1184.F58
#print axioms Raw1184.F58.cross0_828_h0_159
