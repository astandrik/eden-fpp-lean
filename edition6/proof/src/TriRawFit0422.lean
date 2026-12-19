import TriRawFitBridge
import TriRawVerified
import TriRawAt0422
import S6Raw0422

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0422at0 : fitRange 4 2 2 c0422 0 16 = true := by decide +kernel
theorem verify0422at16 : fitRange 4 2 2 c0422 16 16 = true := by decide +kernel
theorem verify0422at32 : fitRange 4 2 2 c0422 32 16 = true := by decide +kernel
theorem verify0422at48 : fitRange 4 2 2 c0422 48 16 = true := by decide +kernel
theorem verify0422at64 : fitRange 4 2 2 c0422 64 16 = true := by decide +kernel
theorem verify0422at80 : fitRange 4 2 2 c0422 80 16 = true := by decide +kernel
theorem verify0422at96 : fitRange 4 2 2 c0422 96 16 = true := by decide +kernel
theorem verify0422at112 : fitRange 4 2 2 c0422 112 16 = true := by decide +kernel
theorem verify0422at128 : fitRange 4 2 2 c0422 128 16 = true := by decide +kernel
theorem verify0422at144 : fitRange 4 2 2 c0422 144 16 = true := by decide +kernel
theorem verify0422at160 : fitRange 4 2 2 c0422 160 16 = true := by decide +kernel
theorem verify0422at176 : fitRange 4 2 2 c0422 176 16 = true := by decide +kernel
theorem verify0422at192 : fitRange 4 2 2 c0422 192 16 = true := by decide +kernel
theorem verify0422at208 : fitRange 4 2 2 c0422 208 16 = true := by decide +kernel
theorem verify0422at224 : fitRange 4 2 2 c0422 224 16 = true := by decide +kernel
theorem verify0422at240 : fitRange 4 2 2 c0422 240 16 = true := by decide +kernel
theorem verify0422at256 : fitRange 4 2 2 c0422 256 16 = true := by decide +kernel
theorem verify0422at272 : fitRange 4 2 2 c0422 272 16 = true := by decide +kernel
theorem verify0422at288 : fitRange 4 2 2 c0422 288 4 = true := by decide +kernel

theorem whole0422 : fitRange 4 2 2 c0422 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0422at0 verify0422at16) (fit_append (x:=16) (y:=16) verify0422at32 verify0422at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0422at64 verify0422at80) (fit_append (x:=16) (y:=16) verify0422at96 verify0422at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0422at128 verify0422at144) (fit_append (x:=16) (y:=16) verify0422at160 verify0422at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0422at192 verify0422at208) (fit_append (x:=16) (y:=16) verify0422at224 verify0422at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0422at256 verify0422at272) verify0422at288))
theorem count0422 : c0422.length = 292 := by decide +kernel

theorem fitted0422 : Fitted 4 2 2 EdenSix.c0422 := by
  have h : central 4 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 4 2 2 h) safe0422 whole0422 count0422 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0422
#print axioms EdenTri.Raw.fitted0422
