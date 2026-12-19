import TriRawFitBridge
import TriRawVerified
import TriRawAt0500
import S6Raw0500

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0500at0 : fitRange 5 0 0 c0500 0 16 = true := by decide +kernel
theorem verify0500at16 : fitRange 5 0 0 c0500 16 16 = true := by decide +kernel
theorem verify0500at32 : fitRange 5 0 0 c0500 32 16 = true := by decide +kernel
theorem verify0500at48 : fitRange 5 0 0 c0500 48 16 = true := by decide +kernel
theorem verify0500at64 : fitRange 5 0 0 c0500 64 16 = true := by decide +kernel
theorem verify0500at80 : fitRange 5 0 0 c0500 80 16 = true := by decide +kernel
theorem verify0500at96 : fitRange 5 0 0 c0500 96 16 = true := by decide +kernel
theorem verify0500at112 : fitRange 5 0 0 c0500 112 16 = true := by decide +kernel
theorem verify0500at128 : fitRange 5 0 0 c0500 128 16 = true := by decide +kernel
theorem verify0500at144 : fitRange 5 0 0 c0500 144 16 = true := by decide +kernel
theorem verify0500at160 : fitRange 5 0 0 c0500 160 16 = true := by decide +kernel
theorem verify0500at176 : fitRange 5 0 0 c0500 176 16 = true := by decide +kernel
theorem verify0500at192 : fitRange 5 0 0 c0500 192 16 = true := by decide +kernel
theorem verify0500at208 : fitRange 5 0 0 c0500 208 16 = true := by decide +kernel
theorem verify0500at224 : fitRange 5 0 0 c0500 224 16 = true := by decide +kernel
theorem verify0500at240 : fitRange 5 0 0 c0500 240 16 = true := by decide +kernel
theorem verify0500at256 : fitRange 5 0 0 c0500 256 16 = true := by decide +kernel
theorem verify0500at272 : fitRange 5 0 0 c0500 272 16 = true := by decide +kernel
theorem verify0500at288 : fitRange 5 0 0 c0500 288 8 = true := by decide +kernel

theorem whole0500 : fitRange 5 0 0 c0500 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0500at0 verify0500at16) (fit_append (x:=16) (y:=16) verify0500at32 verify0500at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0500at64 verify0500at80) (fit_append (x:=16) (y:=16) verify0500at96 verify0500at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0500at128 verify0500at144) (fit_append (x:=16) (y:=16) verify0500at160 verify0500at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0500at192 verify0500at208) (fit_append (x:=16) (y:=16) verify0500at224 verify0500at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0500at256 verify0500at272) verify0500at288))
theorem count0500 : c0500.length = 296 := by decide +kernel

theorem fitted0500 : Fitted 5 0 0 EdenSix.c0500 := by
  have h : central 5 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 5 0 0 h) safe0500 whole0500 count0500 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0500
#print axioms EdenTri.Raw.fitted0500
