import TriRawFitBridge
import TriRawVerified
import TriRawAt0922
import S6Raw0922

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0922at0 : fitRange 9 2 2 c0922 0 16 = true := by decide +kernel
theorem verify0922at16 : fitRange 9 2 2 c0922 16 16 = true := by decide +kernel
theorem verify0922at32 : fitRange 9 2 2 c0922 32 16 = true := by decide +kernel
theorem verify0922at48 : fitRange 9 2 2 c0922 48 16 = true := by decide +kernel
theorem verify0922at64 : fitRange 9 2 2 c0922 64 16 = true := by decide +kernel
theorem verify0922at80 : fitRange 9 2 2 c0922 80 16 = true := by decide +kernel
theorem verify0922at96 : fitRange 9 2 2 c0922 96 16 = true := by decide +kernel
theorem verify0922at112 : fitRange 9 2 2 c0922 112 16 = true := by decide +kernel
theorem verify0922at128 : fitRange 9 2 2 c0922 128 16 = true := by decide +kernel
theorem verify0922at144 : fitRange 9 2 2 c0922 144 16 = true := by decide +kernel
theorem verify0922at160 : fitRange 9 2 2 c0922 160 16 = true := by decide +kernel
theorem verify0922at176 : fitRange 9 2 2 c0922 176 16 = true := by decide +kernel
theorem verify0922at192 : fitRange 9 2 2 c0922 192 16 = true := by decide +kernel
theorem verify0922at208 : fitRange 9 2 2 c0922 208 16 = true := by decide +kernel
theorem verify0922at224 : fitRange 9 2 2 c0922 224 16 = true := by decide +kernel
theorem verify0922at240 : fitRange 9 2 2 c0922 240 16 = true := by decide +kernel
theorem verify0922at256 : fitRange 9 2 2 c0922 256 16 = true := by decide +kernel
theorem verify0922at272 : fitRange 9 2 2 c0922 272 16 = true := by decide +kernel
theorem verify0922at288 : fitRange 9 2 2 c0922 288 16 = true := by decide +kernel
theorem verify0922at304 : fitRange 9 2 2 c0922 304 8 = true := by decide +kernel

theorem whole0922 : fitRange 9 2 2 c0922 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0922at0 verify0922at16) (fit_append (x:=16) (y:=16) verify0922at32 verify0922at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0922at64 verify0922at80) (fit_append (x:=16) (y:=16) verify0922at96 verify0922at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0922at128 verify0922at144) (fit_append (x:=16) (y:=16) verify0922at160 verify0922at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0922at192 verify0922at208) (fit_append (x:=16) (y:=16) verify0922at224 verify0922at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0922at256 verify0922at272) (fit_append (x:=16) (y:=8) verify0922at288 verify0922at304)))
theorem count0922 : c0922.length = 312 := by decide +kernel

theorem fitted0922 : Fitted 9 2 2 EdenSix.c0922 := by
  have h : central 9 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 9 2 2 h) safe0922 whole0922 count0922 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0922
#print axioms EdenTri.Raw.fitted0922
