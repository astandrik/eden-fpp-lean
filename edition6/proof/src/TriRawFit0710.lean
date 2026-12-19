import TriRawFitBridge
import TriRawVerified
import TriRawAt0710
import S6Raw0710

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0710at0 : fitRange 7 1 0 c0710 0 16 = true := by decide +kernel
theorem verify0710at16 : fitRange 7 1 0 c0710 16 16 = true := by decide +kernel
theorem verify0710at32 : fitRange 7 1 0 c0710 32 16 = true := by decide +kernel
theorem verify0710at48 : fitRange 7 1 0 c0710 48 16 = true := by decide +kernel
theorem verify0710at64 : fitRange 7 1 0 c0710 64 16 = true := by decide +kernel
theorem verify0710at80 : fitRange 7 1 0 c0710 80 16 = true := by decide +kernel
theorem verify0710at96 : fitRange 7 1 0 c0710 96 16 = true := by decide +kernel
theorem verify0710at112 : fitRange 7 1 0 c0710 112 16 = true := by decide +kernel
theorem verify0710at128 : fitRange 7 1 0 c0710 128 16 = true := by decide +kernel
theorem verify0710at144 : fitRange 7 1 0 c0710 144 16 = true := by decide +kernel
theorem verify0710at160 : fitRange 7 1 0 c0710 160 16 = true := by decide +kernel
theorem verify0710at176 : fitRange 7 1 0 c0710 176 16 = true := by decide +kernel
theorem verify0710at192 : fitRange 7 1 0 c0710 192 16 = true := by decide +kernel
theorem verify0710at208 : fitRange 7 1 0 c0710 208 16 = true := by decide +kernel
theorem verify0710at224 : fitRange 7 1 0 c0710 224 16 = true := by decide +kernel
theorem verify0710at240 : fitRange 7 1 0 c0710 240 16 = true := by decide +kernel
theorem verify0710at256 : fitRange 7 1 0 c0710 256 16 = true := by decide +kernel
theorem verify0710at272 : fitRange 7 1 0 c0710 272 16 = true := by decide +kernel
theorem verify0710at288 : fitRange 7 1 0 c0710 288 16 = true := by decide +kernel

theorem whole0710 : fitRange 7 1 0 c0710 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0710at0 verify0710at16) (fit_append (x:=16) (y:=16) verify0710at32 verify0710at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0710at64 verify0710at80) (fit_append (x:=16) (y:=16) verify0710at96 verify0710at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0710at128 verify0710at144) (fit_append (x:=16) (y:=16) verify0710at160 verify0710at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0710at192 verify0710at208) (fit_append (x:=16) (y:=16) verify0710at224 verify0710at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0710at256 verify0710at272) verify0710at288))
theorem count0710 : c0710.length = 304 := by decide +kernel

theorem fitted0710 : Fitted 7 1 0 EdenSix.c0710 := by
  have h : central 7 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 7 1 0 h) safe0710 whole0710 count0710 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0710
#print axioms EdenTri.Raw.fitted0710
