import TriRawFitBridge
import TriRawVerified
import TriRawAt0320
import S6Raw0320

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0320at0 : fitRange 3 2 0 c0320 0 16 = true := by decide +kernel
theorem verify0320at16 : fitRange 3 2 0 c0320 16 16 = true := by decide +kernel
theorem verify0320at32 : fitRange 3 2 0 c0320 32 16 = true := by decide +kernel
theorem verify0320at48 : fitRange 3 2 0 c0320 48 16 = true := by decide +kernel
theorem verify0320at64 : fitRange 3 2 0 c0320 64 16 = true := by decide +kernel
theorem verify0320at80 : fitRange 3 2 0 c0320 80 16 = true := by decide +kernel
theorem verify0320at96 : fitRange 3 2 0 c0320 96 16 = true := by decide +kernel
theorem verify0320at112 : fitRange 3 2 0 c0320 112 16 = true := by decide +kernel
theorem verify0320at128 : fitRange 3 2 0 c0320 128 16 = true := by decide +kernel
theorem verify0320at144 : fitRange 3 2 0 c0320 144 16 = true := by decide +kernel
theorem verify0320at160 : fitRange 3 2 0 c0320 160 16 = true := by decide +kernel
theorem verify0320at176 : fitRange 3 2 0 c0320 176 16 = true := by decide +kernel
theorem verify0320at192 : fitRange 3 2 0 c0320 192 16 = true := by decide +kernel
theorem verify0320at208 : fitRange 3 2 0 c0320 208 16 = true := by decide +kernel
theorem verify0320at224 : fitRange 3 2 0 c0320 224 16 = true := by decide +kernel
theorem verify0320at240 : fitRange 3 2 0 c0320 240 16 = true := by decide +kernel
theorem verify0320at256 : fitRange 3 2 0 c0320 256 16 = true := by decide +kernel
theorem verify0320at272 : fitRange 3 2 0 c0320 272 16 = true := by decide +kernel

theorem whole0320 : fitRange 3 2 0 c0320 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0320at0 verify0320at16) (fit_append (x:=16) (y:=16) verify0320at32 verify0320at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0320at64 verify0320at80) (fit_append (x:=16) (y:=16) verify0320at96 verify0320at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0320at128 verify0320at144) (fit_append (x:=16) (y:=16) verify0320at160 verify0320at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0320at192 verify0320at208) (fit_append (x:=16) (y:=16) verify0320at224 verify0320at240)))) (fit_append (x:=16) (y:=16) verify0320at256 verify0320at272))
theorem count0320 : c0320.length = 288 := by decide +kernel

theorem fitted0320 : Fitted 3 2 0 EdenSix.c0320 := by
  have h : central 3 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 3 2 0 h) safe0320 whole0320 count0320 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0320
#print axioms EdenTri.Raw.fitted0320
