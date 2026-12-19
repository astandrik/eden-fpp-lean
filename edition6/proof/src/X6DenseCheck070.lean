import X6Dense070F

namespace Raw1184.F70
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
theorem cross0_828_h0 : take 0 72 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h72 : take 72 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h79 : take 79 7 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h86 : take 86 6 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h92 : take 92 67 (entry.slotOK Stone.book 1) = true := by decide +kernel
theorem cross0_828_h0_79 : Raw1184.take 0 79 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 72) (m := 7) cross0_828_h0 cross0_828_h72
theorem cross0_828_h86_159 : Raw1184.take 86 73 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 86) (n := 6) (m := 67) cross0_828_h86 cross0_828_h92
theorem cross0_828_h79_159 : Raw1184.take 79 80 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 79) (n := 7) (m := 73) cross0_828_h79 cross0_828_h86_159
theorem cross0_828_h0_159 : Raw1184.take 0 159 (entry.slotOK Stone.book 1) = true :=
  Raw1184.join (a := 0) (n := 79) (m := 80) cross0_828_h0_79 cross0_828_h79_159
end Raw1184.F70
#print axioms Raw1184.F70.cross0_828_h0_159
