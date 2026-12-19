import TriRawFitBridge
import TriRawVerified
import TriRawAt0722
import S6Raw0722

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0722at0 : fitRange 7 2 2 c0722 0 16 = true := by decide +kernel
theorem verify0722at16 : fitRange 7 2 2 c0722 16 16 = true := by decide +kernel
theorem verify0722at32 : fitRange 7 2 2 c0722 32 16 = true := by decide +kernel
theorem verify0722at48 : fitRange 7 2 2 c0722 48 16 = true := by decide +kernel
theorem verify0722at64 : fitRange 7 2 2 c0722 64 16 = true := by decide +kernel
theorem verify0722at80 : fitRange 7 2 2 c0722 80 16 = true := by decide +kernel
theorem verify0722at96 : fitRange 7 2 2 c0722 96 16 = true := by decide +kernel
theorem verify0722at112 : fitRange 7 2 2 c0722 112 16 = true := by decide +kernel
theorem verify0722at128 : fitRange 7 2 2 c0722 128 16 = true := by decide +kernel
theorem verify0722at144 : fitRange 7 2 2 c0722 144 16 = true := by decide +kernel
theorem verify0722at160 : fitRange 7 2 2 c0722 160 16 = true := by decide +kernel
theorem verify0722at176 : fitRange 7 2 2 c0722 176 16 = true := by decide +kernel
theorem verify0722at192 : fitRange 7 2 2 c0722 192 16 = true := by decide +kernel
theorem verify0722at208 : fitRange 7 2 2 c0722 208 16 = true := by decide +kernel
theorem verify0722at224 : fitRange 7 2 2 c0722 224 16 = true := by decide +kernel
theorem verify0722at240 : fitRange 7 2 2 c0722 240 16 = true := by decide +kernel
theorem verify0722at256 : fitRange 7 2 2 c0722 256 16 = true := by decide +kernel
theorem verify0722at272 : fitRange 7 2 2 c0722 272 16 = true := by decide +kernel
theorem verify0722at288 : fitRange 7 2 2 c0722 288 16 = true := by decide +kernel

theorem whole0722 : fitRange 7 2 2 c0722 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0722at0 verify0722at16) (fit_append (x:=16) (y:=16) verify0722at32 verify0722at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0722at64 verify0722at80) (fit_append (x:=16) (y:=16) verify0722at96 verify0722at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0722at128 verify0722at144) (fit_append (x:=16) (y:=16) verify0722at160 verify0722at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0722at192 verify0722at208) (fit_append (x:=16) (y:=16) verify0722at224 verify0722at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0722at256 verify0722at272) verify0722at288))
theorem count0722 : c0722.length = 304 := by decide +kernel

theorem fitted0722 : Fitted 7 2 2 EdenSix.c0722 := by
  have h : central 7 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 7 2 2 h) safe0722 whole0722 count0722 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0722
#print axioms EdenTri.Raw.fitted0722
