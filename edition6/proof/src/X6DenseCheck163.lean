import X6Dense163F

namespace Raw1184.F163
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 57 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h57 : take 57 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h62 : take 62 4 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h66 : take 66 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h69 : take 69 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h72 : take 72 3 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h75 : take 75 5 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h80 : take 80 4 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h84 : take 84 8 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h92 : take 92 67 (entry.slotOK Stone.book 0) = true := by decide +kernel
theorem cross0_828_h0_62 : Raw1184.take 0 62 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 57) (m := 5) cross0_828_h0 cross0_828_h57
theorem cross0_828_h66_72 : Raw1184.take 66 6 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 66) (n := 3) (m := 3) cross0_828_h66 cross0_828_h69
theorem cross0_828_h62_72 : Raw1184.take 62 10 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 62) (n := 4) (m := 6) cross0_828_h62 cross0_828_h66_72
theorem cross0_828_h0_72 : Raw1184.take 0 72 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 62) (m := 10) cross0_828_h0_62 cross0_828_h62_72
theorem cross0_828_h72_80 : Raw1184.take 72 8 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 72) (n := 3) (m := 5) cross0_828_h72 cross0_828_h75
theorem cross0_828_h84_159 : Raw1184.take 84 75 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 84) (n := 8) (m := 67) cross0_828_h84 cross0_828_h92
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 80) (n := 4) (m := 75) cross0_828_h80 cross0_828_h84_159
theorem cross0_828_h72_159 : Raw1184.take 72 87 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 72) (n := 8) (m := 79) cross0_828_h72_80 cross0_828_h80_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 0) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 87) cross0_828_h0_72 cross0_828_h72_159
end Raw1184.F163
#print axioms Raw1184.F163.cross0_828_h0_159
