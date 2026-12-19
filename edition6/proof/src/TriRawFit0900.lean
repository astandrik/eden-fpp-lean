import TriRawFitBridge
import TriRawVerified
import TriRawAt0900
import S6Raw0900

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0900at0 : fitRange 9 0 0 c0900 0 16 = true := by decide +kernel
theorem verify0900at16 : fitRange 9 0 0 c0900 16 16 = true := by decide +kernel
theorem verify0900at32 : fitRange 9 0 0 c0900 32 16 = true := by decide +kernel
theorem verify0900at48 : fitRange 9 0 0 c0900 48 16 = true := by decide +kernel
theorem verify0900at64 : fitRange 9 0 0 c0900 64 16 = true := by decide +kernel
theorem verify0900at80 : fitRange 9 0 0 c0900 80 16 = true := by decide +kernel
theorem verify0900at96 : fitRange 9 0 0 c0900 96 16 = true := by decide +kernel
theorem verify0900at112 : fitRange 9 0 0 c0900 112 16 = true := by decide +kernel
theorem verify0900at128 : fitRange 9 0 0 c0900 128 16 = true := by decide +kernel
theorem verify0900at144 : fitRange 9 0 0 c0900 144 16 = true := by decide +kernel
theorem verify0900at160 : fitRange 9 0 0 c0900 160 16 = true := by decide +kernel
theorem verify0900at176 : fitRange 9 0 0 c0900 176 16 = true := by decide +kernel
theorem verify0900at192 : fitRange 9 0 0 c0900 192 16 = true := by decide +kernel
theorem verify0900at208 : fitRange 9 0 0 c0900 208 16 = true := by decide +kernel
theorem verify0900at224 : fitRange 9 0 0 c0900 224 16 = true := by decide +kernel
theorem verify0900at240 : fitRange 9 0 0 c0900 240 16 = true := by decide +kernel
theorem verify0900at256 : fitRange 9 0 0 c0900 256 16 = true := by decide +kernel
theorem verify0900at272 : fitRange 9 0 0 c0900 272 16 = true := by decide +kernel
theorem verify0900at288 : fitRange 9 0 0 c0900 288 16 = true := by decide +kernel
theorem verify0900at304 : fitRange 9 0 0 c0900 304 8 = true := by decide +kernel

theorem whole0900 : fitRange 9 0 0 c0900 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0900at0 verify0900at16) (fit_append (x:=16) (y:=16) verify0900at32 verify0900at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0900at64 verify0900at80) (fit_append (x:=16) (y:=16) verify0900at96 verify0900at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0900at128 verify0900at144) (fit_append (x:=16) (y:=16) verify0900at160 verify0900at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0900at192 verify0900at208) (fit_append (x:=16) (y:=16) verify0900at224 verify0900at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0900at256 verify0900at272) (fit_append (x:=16) (y:=8) verify0900at288 verify0900at304)))
theorem count0900 : c0900.length = 312 := by decide +kernel

theorem fitted0900 : Fitted 9 0 0 EdenSix.c0900 := by
  have h : central 9 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 9 0 0 h) safe0900 whole0900 count0900 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0900
#print axioms EdenTri.Raw.fitted0900
