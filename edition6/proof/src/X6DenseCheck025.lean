import X6Dense025F

namespace Raw1184.F25
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 69 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h69 : take 69 5 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h74 : take 74 3 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h77 : take 77 3 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h80 : take 80 5 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h85 : take 85 4 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h89 : take 89 4 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h93 : take 93 7 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h100 : take 100 59 (entry.slotOK Stone.book 20) = true := by decide +kernel
theorem cross0_828_h0_74 : Raw1184.take 0 74 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 0) (n := 69) (m := 5) cross0_828_h0 cross0_828_h69
theorem cross0_828_h74_80 : Raw1184.take 74 6 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 74) (n := 3) (m := 3) cross0_828_h74 cross0_828_h77
theorem cross0_828_h0_80 : Raw1184.take 0 80 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 0) (n := 74) (m := 6) cross0_828_h0_74 cross0_828_h74_80
theorem cross0_828_h80_89 : Raw1184.take 80 9 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 80) (n := 5) (m := 4) cross0_828_h80 cross0_828_h85
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 93) (n := 7) (m := 59) cross0_828_h93 cross0_828_h100
theorem cross0_828_h89_159 : Raw1184.take 89 70 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 89) (n := 4) (m := 66) cross0_828_h89 cross0_828_h93_159
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 80) (n := 9) (m := 70) cross0_828_h80_89 cross0_828_h89_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 20) = true :=
  Raw1184.join (a := 0) (n := 80) (m := 79) cross0_828_h0_80 cross0_828_h80_159
end Raw1184.F25
#print axioms Raw1184.F25.cross0_828_h0_159
