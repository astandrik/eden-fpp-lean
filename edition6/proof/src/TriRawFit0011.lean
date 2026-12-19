import TriRawFitBridge
import TriRawVerified
import TriRawAt0011
import S6Raw0011

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0011at0 : fitRange 0 1 1 c0011 0 16 = true := by decide +kernel
theorem verify0011at16 : fitRange 0 1 1 c0011 16 16 = true := by decide +kernel
theorem verify0011at32 : fitRange 0 1 1 c0011 32 16 = true := by decide +kernel
theorem verify0011at48 : fitRange 0 1 1 c0011 48 16 = true := by decide +kernel
theorem verify0011at64 : fitRange 0 1 1 c0011 64 16 = true := by decide +kernel
theorem verify0011at80 : fitRange 0 1 1 c0011 80 16 = true := by decide +kernel
theorem verify0011at96 : fitRange 0 1 1 c0011 96 16 = true := by decide +kernel
theorem verify0011at112 : fitRange 0 1 1 c0011 112 16 = true := by decide +kernel
theorem verify0011at128 : fitRange 0 1 1 c0011 128 16 = true := by decide +kernel
theorem verify0011at144 : fitRange 0 1 1 c0011 144 16 = true := by decide +kernel
theorem verify0011at160 : fitRange 0 1 1 c0011 160 16 = true := by decide +kernel
theorem verify0011at176 : fitRange 0 1 1 c0011 176 16 = true := by decide +kernel
theorem verify0011at192 : fitRange 0 1 1 c0011 192 16 = true := by decide +kernel
theorem verify0011at208 : fitRange 0 1 1 c0011 208 16 = true := by decide +kernel
theorem verify0011at224 : fitRange 0 1 1 c0011 224 16 = true := by decide +kernel
theorem verify0011at240 : fitRange 0 1 1 c0011 240 16 = true := by decide +kernel
theorem verify0011at256 : fitRange 0 1 1 c0011 256 16 = true := by decide +kernel
theorem verify0011at272 : fitRange 0 1 1 c0011 272 4 = true := by decide +kernel

theorem whole0011 : fitRange 0 1 1 c0011 0 276 = true :=
  (fit_append (x:=256) (y:=20) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0011at0 verify0011at16) (fit_append (x:=16) (y:=16) verify0011at32 verify0011at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0011at64 verify0011at80) (fit_append (x:=16) (y:=16) verify0011at96 verify0011at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0011at128 verify0011at144) (fit_append (x:=16) (y:=16) verify0011at160 verify0011at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0011at192 verify0011at208) (fit_append (x:=16) (y:=16) verify0011at224 verify0011at240)))) (fit_append (x:=16) (y:=4) verify0011at256 verify0011at272))
theorem count0011 : c0011.length = 276 := by decide +kernel

theorem fitted0011 : Fitted 0 1 1 EdenSix.c0011 := by
  have h : central 0 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 0 1 1 h) safe0011 whole0011 count0011 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0011
#print axioms EdenTri.Raw.fitted0011
