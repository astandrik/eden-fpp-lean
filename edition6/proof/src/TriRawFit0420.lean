import TriRawFitBridge
import TriRawVerified
import TriRawAt0420
import S6Raw0420

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0420at0 : fitRange 4 2 0 c0420 0 16 = true := by decide +kernel
theorem verify0420at16 : fitRange 4 2 0 c0420 16 16 = true := by decide +kernel
theorem verify0420at32 : fitRange 4 2 0 c0420 32 16 = true := by decide +kernel
theorem verify0420at48 : fitRange 4 2 0 c0420 48 16 = true := by decide +kernel
theorem verify0420at64 : fitRange 4 2 0 c0420 64 16 = true := by decide +kernel
theorem verify0420at80 : fitRange 4 2 0 c0420 80 16 = true := by decide +kernel
theorem verify0420at96 : fitRange 4 2 0 c0420 96 16 = true := by decide +kernel
theorem verify0420at112 : fitRange 4 2 0 c0420 112 16 = true := by decide +kernel
theorem verify0420at128 : fitRange 4 2 0 c0420 128 16 = true := by decide +kernel
theorem verify0420at144 : fitRange 4 2 0 c0420 144 16 = true := by decide +kernel
theorem verify0420at160 : fitRange 4 2 0 c0420 160 16 = true := by decide +kernel
theorem verify0420at176 : fitRange 4 2 0 c0420 176 16 = true := by decide +kernel
theorem verify0420at192 : fitRange 4 2 0 c0420 192 16 = true := by decide +kernel
theorem verify0420at208 : fitRange 4 2 0 c0420 208 16 = true := by decide +kernel
theorem verify0420at224 : fitRange 4 2 0 c0420 224 16 = true := by decide +kernel
theorem verify0420at240 : fitRange 4 2 0 c0420 240 16 = true := by decide +kernel
theorem verify0420at256 : fitRange 4 2 0 c0420 256 16 = true := by decide +kernel
theorem verify0420at272 : fitRange 4 2 0 c0420 272 16 = true := by decide +kernel
theorem verify0420at288 : fitRange 4 2 0 c0420 288 4 = true := by decide +kernel

theorem whole0420 : fitRange 4 2 0 c0420 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0420at0 verify0420at16) (fit_append (x:=16) (y:=16) verify0420at32 verify0420at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0420at64 verify0420at80) (fit_append (x:=16) (y:=16) verify0420at96 verify0420at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0420at128 verify0420at144) (fit_append (x:=16) (y:=16) verify0420at160 verify0420at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0420at192 verify0420at208) (fit_append (x:=16) (y:=16) verify0420at224 verify0420at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0420at256 verify0420at272) verify0420at288))
theorem count0420 : c0420.length = 292 := by decide +kernel

theorem fitted0420 : Fitted 4 2 0 EdenSix.c0420 := by
  have h : central 4 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 4 2 0 h) safe0420 whole0420 count0420 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0420
#print axioms EdenTri.Raw.fitted0420
