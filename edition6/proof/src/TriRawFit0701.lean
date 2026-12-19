import TriRawFitBridge
import TriRawVerified
import TriRawAt0701
import S6Raw0701

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0701at0 : fitRange 7 0 1 c0701 0 16 = true := by decide +kernel
theorem verify0701at16 : fitRange 7 0 1 c0701 16 16 = true := by decide +kernel
theorem verify0701at32 : fitRange 7 0 1 c0701 32 16 = true := by decide +kernel
theorem verify0701at48 : fitRange 7 0 1 c0701 48 16 = true := by decide +kernel
theorem verify0701at64 : fitRange 7 0 1 c0701 64 16 = true := by decide +kernel
theorem verify0701at80 : fitRange 7 0 1 c0701 80 16 = true := by decide +kernel
theorem verify0701at96 : fitRange 7 0 1 c0701 96 16 = true := by decide +kernel
theorem verify0701at112 : fitRange 7 0 1 c0701 112 16 = true := by decide +kernel
theorem verify0701at128 : fitRange 7 0 1 c0701 128 16 = true := by decide +kernel
theorem verify0701at144 : fitRange 7 0 1 c0701 144 16 = true := by decide +kernel
theorem verify0701at160 : fitRange 7 0 1 c0701 160 16 = true := by decide +kernel
theorem verify0701at176 : fitRange 7 0 1 c0701 176 16 = true := by decide +kernel
theorem verify0701at192 : fitRange 7 0 1 c0701 192 16 = true := by decide +kernel
theorem verify0701at208 : fitRange 7 0 1 c0701 208 16 = true := by decide +kernel
theorem verify0701at224 : fitRange 7 0 1 c0701 224 16 = true := by decide +kernel
theorem verify0701at240 : fitRange 7 0 1 c0701 240 16 = true := by decide +kernel
theorem verify0701at256 : fitRange 7 0 1 c0701 256 16 = true := by decide +kernel
theorem verify0701at272 : fitRange 7 0 1 c0701 272 16 = true := by decide +kernel
theorem verify0701at288 : fitRange 7 0 1 c0701 288 16 = true := by decide +kernel

theorem whole0701 : fitRange 7 0 1 c0701 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0701at0 verify0701at16) (fit_append (x:=16) (y:=16) verify0701at32 verify0701at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0701at64 verify0701at80) (fit_append (x:=16) (y:=16) verify0701at96 verify0701at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0701at128 verify0701at144) (fit_append (x:=16) (y:=16) verify0701at160 verify0701at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0701at192 verify0701at208) (fit_append (x:=16) (y:=16) verify0701at224 verify0701at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0701at256 verify0701at272) verify0701at288))
theorem count0701 : c0701.length = 304 := by decide +kernel

theorem fitted0701 : Fitted 7 0 1 EdenSix.c0701 := by
  have h : central 7 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 7 0 1 h) safe0701 whole0701 count0701 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0701
#print axioms EdenTri.Raw.fitted0701
