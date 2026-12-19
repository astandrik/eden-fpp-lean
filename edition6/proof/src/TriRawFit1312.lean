import TriRawFitBridge
import TriRawVerified
import TriRawAt1312
import S6Raw1312

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1312at0 : fitRange 13 1 2 c1312 0 16 = true := by decide +kernel
theorem verify1312at16 : fitRange 13 1 2 c1312 16 16 = true := by decide +kernel
theorem verify1312at32 : fitRange 13 1 2 c1312 32 16 = true := by decide +kernel
theorem verify1312at48 : fitRange 13 1 2 c1312 48 16 = true := by decide +kernel
theorem verify1312at64 : fitRange 13 1 2 c1312 64 16 = true := by decide +kernel
theorem verify1312at80 : fitRange 13 1 2 c1312 80 16 = true := by decide +kernel
theorem verify1312at96 : fitRange 13 1 2 c1312 96 16 = true := by decide +kernel
theorem verify1312at112 : fitRange 13 1 2 c1312 112 16 = true := by decide +kernel
theorem verify1312at128 : fitRange 13 1 2 c1312 128 16 = true := by decide +kernel
theorem verify1312at144 : fitRange 13 1 2 c1312 144 16 = true := by decide +kernel
theorem verify1312at160 : fitRange 13 1 2 c1312 160 16 = true := by decide +kernel
theorem verify1312at176 : fitRange 13 1 2 c1312 176 16 = true := by decide +kernel
theorem verify1312at192 : fitRange 13 1 2 c1312 192 16 = true := by decide +kernel
theorem verify1312at208 : fitRange 13 1 2 c1312 208 16 = true := by decide +kernel
theorem verify1312at224 : fitRange 13 1 2 c1312 224 16 = true := by decide +kernel
theorem verify1312at240 : fitRange 13 1 2 c1312 240 16 = true := by decide +kernel
theorem verify1312at256 : fitRange 13 1 2 c1312 256 16 = true := by decide +kernel
theorem verify1312at272 : fitRange 13 1 2 c1312 272 16 = true := by decide +kernel
theorem verify1312at288 : fitRange 13 1 2 c1312 288 16 = true := by decide +kernel
theorem verify1312at304 : fitRange 13 1 2 c1312 304 16 = true := by decide +kernel
theorem verify1312at320 : fitRange 13 1 2 c1312 320 8 = true := by decide +kernel

theorem whole1312 : fitRange 13 1 2 c1312 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1312at0 verify1312at16) (fit_append (x:=16) (y:=16) verify1312at32 verify1312at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1312at64 verify1312at80) (fit_append (x:=16) (y:=16) verify1312at96 verify1312at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1312at128 verify1312at144) (fit_append (x:=16) (y:=16) verify1312at160 verify1312at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1312at192 verify1312at208) (fit_append (x:=16) (y:=16) verify1312at224 verify1312at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1312at256 verify1312at272) (fit_append (x:=16) (y:=16) verify1312at288 verify1312at304)) verify1312at320))
theorem count1312 : c1312.length = 328 := by decide +kernel

theorem fitted1312 : Fitted 13 1 2 EdenSix.c1312 := by
  have h : central 13 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 13 1 2 h) safe1312 whole1312 count1312 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1312
#print axioms EdenTri.Raw.fitted1312
