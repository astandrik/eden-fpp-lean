import TriRawFitBridge
import TriRawVerified
import TriRawAt0700
import S6Raw0700

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0700at0 : fitRange 7 0 0 c0700 0 16 = true := by decide +kernel
theorem verify0700at16 : fitRange 7 0 0 c0700 16 16 = true := by decide +kernel
theorem verify0700at32 : fitRange 7 0 0 c0700 32 16 = true := by decide +kernel
theorem verify0700at48 : fitRange 7 0 0 c0700 48 16 = true := by decide +kernel
theorem verify0700at64 : fitRange 7 0 0 c0700 64 16 = true := by decide +kernel
theorem verify0700at80 : fitRange 7 0 0 c0700 80 16 = true := by decide +kernel
theorem verify0700at96 : fitRange 7 0 0 c0700 96 16 = true := by decide +kernel
theorem verify0700at112 : fitRange 7 0 0 c0700 112 16 = true := by decide +kernel
theorem verify0700at128 : fitRange 7 0 0 c0700 128 16 = true := by decide +kernel
theorem verify0700at144 : fitRange 7 0 0 c0700 144 16 = true := by decide +kernel
theorem verify0700at160 : fitRange 7 0 0 c0700 160 16 = true := by decide +kernel
theorem verify0700at176 : fitRange 7 0 0 c0700 176 16 = true := by decide +kernel
theorem verify0700at192 : fitRange 7 0 0 c0700 192 16 = true := by decide +kernel
theorem verify0700at208 : fitRange 7 0 0 c0700 208 16 = true := by decide +kernel
theorem verify0700at224 : fitRange 7 0 0 c0700 224 16 = true := by decide +kernel
theorem verify0700at240 : fitRange 7 0 0 c0700 240 16 = true := by decide +kernel
theorem verify0700at256 : fitRange 7 0 0 c0700 256 16 = true := by decide +kernel
theorem verify0700at272 : fitRange 7 0 0 c0700 272 16 = true := by decide +kernel
theorem verify0700at288 : fitRange 7 0 0 c0700 288 16 = true := by decide +kernel

theorem whole0700 : fitRange 7 0 0 c0700 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0700at0 verify0700at16) (fit_append (x:=16) (y:=16) verify0700at32 verify0700at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0700at64 verify0700at80) (fit_append (x:=16) (y:=16) verify0700at96 verify0700at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0700at128 verify0700at144) (fit_append (x:=16) (y:=16) verify0700at160 verify0700at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0700at192 verify0700at208) (fit_append (x:=16) (y:=16) verify0700at224 verify0700at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0700at256 verify0700at272) verify0700at288))
theorem count0700 : c0700.length = 304 := by decide +kernel

theorem fitted0700 : Fitted 7 0 0 EdenSix.c0700 := by
  have h : central 7 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 7 0 0 h) safe0700 whole0700 count0700 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0700
#print axioms EdenTri.Raw.fitted0700
