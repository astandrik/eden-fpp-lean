import TriRawFitBridge
import TriRawVerified
import TriRawAt1521
import S6Raw1521

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1521at0 : fitRange 15 2 1 c1521 0 16 = true := by decide +kernel
theorem verify1521at16 : fitRange 15 2 1 c1521 16 16 = true := by decide +kernel
theorem verify1521at32 : fitRange 15 2 1 c1521 32 16 = true := by decide +kernel
theorem verify1521at48 : fitRange 15 2 1 c1521 48 16 = true := by decide +kernel
theorem verify1521at64 : fitRange 15 2 1 c1521 64 16 = true := by decide +kernel
theorem verify1521at80 : fitRange 15 2 1 c1521 80 16 = true := by decide +kernel
theorem verify1521at96 : fitRange 15 2 1 c1521 96 16 = true := by decide +kernel
theorem verify1521at112 : fitRange 15 2 1 c1521 112 16 = true := by decide +kernel
theorem verify1521at128 : fitRange 15 2 1 c1521 128 16 = true := by decide +kernel
theorem verify1521at144 : fitRange 15 2 1 c1521 144 16 = true := by decide +kernel
theorem verify1521at160 : fitRange 15 2 1 c1521 160 16 = true := by decide +kernel
theorem verify1521at176 : fitRange 15 2 1 c1521 176 16 = true := by decide +kernel
theorem verify1521at192 : fitRange 15 2 1 c1521 192 16 = true := by decide +kernel
theorem verify1521at208 : fitRange 15 2 1 c1521 208 16 = true := by decide +kernel
theorem verify1521at224 : fitRange 15 2 1 c1521 224 16 = true := by decide +kernel
theorem verify1521at240 : fitRange 15 2 1 c1521 240 16 = true := by decide +kernel
theorem verify1521at256 : fitRange 15 2 1 c1521 256 16 = true := by decide +kernel
theorem verify1521at272 : fitRange 15 2 1 c1521 272 16 = true := by decide +kernel
theorem verify1521at288 : fitRange 15 2 1 c1521 288 16 = true := by decide +kernel
theorem verify1521at304 : fitRange 15 2 1 c1521 304 16 = true := by decide +kernel
theorem verify1521at320 : fitRange 15 2 1 c1521 320 16 = true := by decide +kernel

theorem whole1521 : fitRange 15 2 1 c1521 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1521at0 verify1521at16) (fit_append (x:=16) (y:=16) verify1521at32 verify1521at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1521at64 verify1521at80) (fit_append (x:=16) (y:=16) verify1521at96 verify1521at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1521at128 verify1521at144) (fit_append (x:=16) (y:=16) verify1521at160 verify1521at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1521at192 verify1521at208) (fit_append (x:=16) (y:=16) verify1521at224 verify1521at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1521at256 verify1521at272) (fit_append (x:=16) (y:=16) verify1521at288 verify1521at304)) verify1521at320))
theorem count1521 : c1521.length = 336 := by decide +kernel

theorem fitted1521 : Fitted 15 2 1 EdenSix.c1521 := by
  have h : central 15 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 15 2 1 h) safe1521 whole1521 count1521 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1521
#print axioms EdenTri.Raw.fitted1521
