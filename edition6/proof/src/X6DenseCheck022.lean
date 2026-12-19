import X6Dense022F

namespace Raw1184.F22
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 65 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h65 : take 65 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h69 : take 69 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h76 : take 76 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h80 : take 80 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h83 : take 83 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h86 : take 86 4 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h90 : take 90 3 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h93 : take 93 5 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h98 : take 98 61 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_69 : Raw1184.take 0 69 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 65) (m := 4) cross0_828_h0 cross0_828_h65
theorem cross0_828_h72_80 : Raw1184.take 72 8 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 72) (n := 4) (m := 4) cross0_828_h72 cross0_828_h76
theorem cross0_828_h69_80 : Raw1184.take 69 11 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 69) (n := 3) (m := 8) cross0_828_h69 cross0_828_h72_80
theorem cross0_828_h0_80 : Raw1184.take 0 80 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 69) (m := 11) cross0_828_h0_69 cross0_828_h69_80
theorem cross0_828_h83_90 : Raw1184.take 83 7 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 83) (n := 3) (m := 4) cross0_828_h83 cross0_828_h86
theorem cross0_828_h80_90 : Raw1184.take 80 10 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 3) (m := 7) cross0_828_h80 cross0_828_h83_90
theorem cross0_828_h93_159 : Raw1184.take 93 66 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 93) (n := 5) (m := 61) cross0_828_h93 cross0_828_h98
theorem cross0_828_h90_159 : Raw1184.take 90 69 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 90) (n := 3) (m := 66) cross0_828_h90 cross0_828_h93_159
theorem cross0_828_h80_159 : Raw1184.take 80 79 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 80) (n := 10) (m := 69) cross0_828_h80_90 cross0_828_h90_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 80) (m := 79) cross0_828_h0_80 cross0_828_h80_159
end Raw1184.F22
#print axioms Raw1184.F22.cross0_828_h0_159
