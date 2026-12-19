import TriRawFitBridge
import TriRawVerified
import TriRawAt0312
import S6Raw0312

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0312at0 : fitRange 3 1 2 c0312 0 16 = true := by decide +kernel
theorem verify0312at16 : fitRange 3 1 2 c0312 16 16 = true := by decide +kernel
theorem verify0312at32 : fitRange 3 1 2 c0312 32 16 = true := by decide +kernel
theorem verify0312at48 : fitRange 3 1 2 c0312 48 16 = true := by decide +kernel
theorem verify0312at64 : fitRange 3 1 2 c0312 64 16 = true := by decide +kernel
theorem verify0312at80 : fitRange 3 1 2 c0312 80 16 = true := by decide +kernel
theorem verify0312at96 : fitRange 3 1 2 c0312 96 16 = true := by decide +kernel
theorem verify0312at112 : fitRange 3 1 2 c0312 112 16 = true := by decide +kernel
theorem verify0312at128 : fitRange 3 1 2 c0312 128 16 = true := by decide +kernel
theorem verify0312at144 : fitRange 3 1 2 c0312 144 16 = true := by decide +kernel
theorem verify0312at160 : fitRange 3 1 2 c0312 160 16 = true := by decide +kernel
theorem verify0312at176 : fitRange 3 1 2 c0312 176 16 = true := by decide +kernel
theorem verify0312at192 : fitRange 3 1 2 c0312 192 16 = true := by decide +kernel
theorem verify0312at208 : fitRange 3 1 2 c0312 208 16 = true := by decide +kernel
theorem verify0312at224 : fitRange 3 1 2 c0312 224 16 = true := by decide +kernel
theorem verify0312at240 : fitRange 3 1 2 c0312 240 16 = true := by decide +kernel
theorem verify0312at256 : fitRange 3 1 2 c0312 256 16 = true := by decide +kernel
theorem verify0312at272 : fitRange 3 1 2 c0312 272 16 = true := by decide +kernel

theorem whole0312 : fitRange 3 1 2 c0312 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0312at0 verify0312at16) (fit_append (x:=16) (y:=16) verify0312at32 verify0312at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0312at64 verify0312at80) (fit_append (x:=16) (y:=16) verify0312at96 verify0312at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0312at128 verify0312at144) (fit_append (x:=16) (y:=16) verify0312at160 verify0312at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0312at192 verify0312at208) (fit_append (x:=16) (y:=16) verify0312at224 verify0312at240)))) (fit_append (x:=16) (y:=16) verify0312at256 verify0312at272))
theorem count0312 : c0312.length = 288 := by decide +kernel

theorem fitted0312 : Fitted 3 1 2 EdenSix.c0312 := by
  have h : central 3 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 3 1 2 h) safe0312 whole0312 count0312 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0312
#print axioms EdenTri.Raw.fitted0312
