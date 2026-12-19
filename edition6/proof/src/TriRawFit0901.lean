import TriRawFitBridge
import TriRawVerified
import TriRawAt0901
import S6Raw0901

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0901at0 : fitRange 9 0 1 c0901 0 16 = true := by decide +kernel
theorem verify0901at16 : fitRange 9 0 1 c0901 16 16 = true := by decide +kernel
theorem verify0901at32 : fitRange 9 0 1 c0901 32 16 = true := by decide +kernel
theorem verify0901at48 : fitRange 9 0 1 c0901 48 16 = true := by decide +kernel
theorem verify0901at64 : fitRange 9 0 1 c0901 64 16 = true := by decide +kernel
theorem verify0901at80 : fitRange 9 0 1 c0901 80 16 = true := by decide +kernel
theorem verify0901at96 : fitRange 9 0 1 c0901 96 16 = true := by decide +kernel
theorem verify0901at112 : fitRange 9 0 1 c0901 112 16 = true := by decide +kernel
theorem verify0901at128 : fitRange 9 0 1 c0901 128 16 = true := by decide +kernel
theorem verify0901at144 : fitRange 9 0 1 c0901 144 16 = true := by decide +kernel
theorem verify0901at160 : fitRange 9 0 1 c0901 160 16 = true := by decide +kernel
theorem verify0901at176 : fitRange 9 0 1 c0901 176 16 = true := by decide +kernel
theorem verify0901at192 : fitRange 9 0 1 c0901 192 16 = true := by decide +kernel
theorem verify0901at208 : fitRange 9 0 1 c0901 208 16 = true := by decide +kernel
theorem verify0901at224 : fitRange 9 0 1 c0901 224 16 = true := by decide +kernel
theorem verify0901at240 : fitRange 9 0 1 c0901 240 16 = true := by decide +kernel
theorem verify0901at256 : fitRange 9 0 1 c0901 256 16 = true := by decide +kernel
theorem verify0901at272 : fitRange 9 0 1 c0901 272 16 = true := by decide +kernel
theorem verify0901at288 : fitRange 9 0 1 c0901 288 16 = true := by decide +kernel
theorem verify0901at304 : fitRange 9 0 1 c0901 304 8 = true := by decide +kernel

theorem whole0901 : fitRange 9 0 1 c0901 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0901at0 verify0901at16) (fit_append (x:=16) (y:=16) verify0901at32 verify0901at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0901at64 verify0901at80) (fit_append (x:=16) (y:=16) verify0901at96 verify0901at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0901at128 verify0901at144) (fit_append (x:=16) (y:=16) verify0901at160 verify0901at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0901at192 verify0901at208) (fit_append (x:=16) (y:=16) verify0901at224 verify0901at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0901at256 verify0901at272) (fit_append (x:=16) (y:=8) verify0901at288 verify0901at304)))
theorem count0901 : c0901.length = 312 := by decide +kernel

theorem fitted0901 : Fitted 9 0 1 EdenSix.c0901 := by
  have h : central 9 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 9 0 1 h) safe0901 whole0901 count0901 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0901
#print axioms EdenTri.Raw.fitted0901
