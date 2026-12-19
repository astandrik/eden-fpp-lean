import TriRawFitBridge
import TriRawVerified
import TriRawAt0610
import S6Raw0610

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0610at0 : fitRange 6 1 0 c0610 0 16 = true := by decide +kernel
theorem verify0610at16 : fitRange 6 1 0 c0610 16 16 = true := by decide +kernel
theorem verify0610at32 : fitRange 6 1 0 c0610 32 16 = true := by decide +kernel
theorem verify0610at48 : fitRange 6 1 0 c0610 48 16 = true := by decide +kernel
theorem verify0610at64 : fitRange 6 1 0 c0610 64 16 = true := by decide +kernel
theorem verify0610at80 : fitRange 6 1 0 c0610 80 16 = true := by decide +kernel
theorem verify0610at96 : fitRange 6 1 0 c0610 96 16 = true := by decide +kernel
theorem verify0610at112 : fitRange 6 1 0 c0610 112 16 = true := by decide +kernel
theorem verify0610at128 : fitRange 6 1 0 c0610 128 16 = true := by decide +kernel
theorem verify0610at144 : fitRange 6 1 0 c0610 144 16 = true := by decide +kernel
theorem verify0610at160 : fitRange 6 1 0 c0610 160 16 = true := by decide +kernel
theorem verify0610at176 : fitRange 6 1 0 c0610 176 16 = true := by decide +kernel
theorem verify0610at192 : fitRange 6 1 0 c0610 192 16 = true := by decide +kernel
theorem verify0610at208 : fitRange 6 1 0 c0610 208 16 = true := by decide +kernel
theorem verify0610at224 : fitRange 6 1 0 c0610 224 16 = true := by decide +kernel
theorem verify0610at240 : fitRange 6 1 0 c0610 240 16 = true := by decide +kernel
theorem verify0610at256 : fitRange 6 1 0 c0610 256 16 = true := by decide +kernel
theorem verify0610at272 : fitRange 6 1 0 c0610 272 16 = true := by decide +kernel
theorem verify0610at288 : fitRange 6 1 0 c0610 288 12 = true := by decide +kernel

theorem whole0610 : fitRange 6 1 0 c0610 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0610at0 verify0610at16) (fit_append (x:=16) (y:=16) verify0610at32 verify0610at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0610at64 verify0610at80) (fit_append (x:=16) (y:=16) verify0610at96 verify0610at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0610at128 verify0610at144) (fit_append (x:=16) (y:=16) verify0610at160 verify0610at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0610at192 verify0610at208) (fit_append (x:=16) (y:=16) verify0610at224 verify0610at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0610at256 verify0610at272) verify0610at288))
theorem count0610 : c0610.length = 300 := by decide +kernel

theorem fitted0610 : Fitted 6 1 0 EdenSix.c0610 := by
  have h : central 6 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 6 1 0 h) safe0610 whole0610 count0610 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0610
#print axioms EdenTri.Raw.fitted0610
