import TriRawFitBridge
import TriRawVerified
import TriRawAt1512
import S6Raw1512

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1512at0 : fitRange 15 1 2 c1512 0 16 = true := by decide +kernel
theorem verify1512at16 : fitRange 15 1 2 c1512 16 16 = true := by decide +kernel
theorem verify1512at32 : fitRange 15 1 2 c1512 32 16 = true := by decide +kernel
theorem verify1512at48 : fitRange 15 1 2 c1512 48 16 = true := by decide +kernel
theorem verify1512at64 : fitRange 15 1 2 c1512 64 16 = true := by decide +kernel
theorem verify1512at80 : fitRange 15 1 2 c1512 80 16 = true := by decide +kernel
theorem verify1512at96 : fitRange 15 1 2 c1512 96 16 = true := by decide +kernel
theorem verify1512at112 : fitRange 15 1 2 c1512 112 16 = true := by decide +kernel
theorem verify1512at128 : fitRange 15 1 2 c1512 128 16 = true := by decide +kernel
theorem verify1512at144 : fitRange 15 1 2 c1512 144 16 = true := by decide +kernel
theorem verify1512at160 : fitRange 15 1 2 c1512 160 16 = true := by decide +kernel
theorem verify1512at176 : fitRange 15 1 2 c1512 176 16 = true := by decide +kernel
theorem verify1512at192 : fitRange 15 1 2 c1512 192 16 = true := by decide +kernel
theorem verify1512at208 : fitRange 15 1 2 c1512 208 16 = true := by decide +kernel
theorem verify1512at224 : fitRange 15 1 2 c1512 224 16 = true := by decide +kernel
theorem verify1512at240 : fitRange 15 1 2 c1512 240 16 = true := by decide +kernel
theorem verify1512at256 : fitRange 15 1 2 c1512 256 16 = true := by decide +kernel
theorem verify1512at272 : fitRange 15 1 2 c1512 272 16 = true := by decide +kernel
theorem verify1512at288 : fitRange 15 1 2 c1512 288 16 = true := by decide +kernel
theorem verify1512at304 : fitRange 15 1 2 c1512 304 16 = true := by decide +kernel
theorem verify1512at320 : fitRange 15 1 2 c1512 320 16 = true := by decide +kernel

theorem whole1512 : fitRange 15 1 2 c1512 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1512at0 verify1512at16) (fit_append (x:=16) (y:=16) verify1512at32 verify1512at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1512at64 verify1512at80) (fit_append (x:=16) (y:=16) verify1512at96 verify1512at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1512at128 verify1512at144) (fit_append (x:=16) (y:=16) verify1512at160 verify1512at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1512at192 verify1512at208) (fit_append (x:=16) (y:=16) verify1512at224 verify1512at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1512at256 verify1512at272) (fit_append (x:=16) (y:=16) verify1512at288 verify1512at304)) verify1512at320))
theorem count1512 : c1512.length = 336 := by decide +kernel

theorem fitted1512 : Fitted 15 1 2 EdenSix.c1512 := by
  have h : central 15 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 15 1 2 h) safe1512 whole1512 count1512 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1512
#print axioms EdenTri.Raw.fitted1512
