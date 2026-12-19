import TriRawFitBridge
import TriRawVerified
import TriRawAt0102
import S6Raw0102

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0102at0 : fitRange 1 0 2 c0102 0 16 = true := by decide +kernel
theorem verify0102at16 : fitRange 1 0 2 c0102 16 16 = true := by decide +kernel
theorem verify0102at32 : fitRange 1 0 2 c0102 32 16 = true := by decide +kernel
theorem verify0102at48 : fitRange 1 0 2 c0102 48 16 = true := by decide +kernel
theorem verify0102at64 : fitRange 1 0 2 c0102 64 16 = true := by decide +kernel
theorem verify0102at80 : fitRange 1 0 2 c0102 80 16 = true := by decide +kernel
theorem verify0102at96 : fitRange 1 0 2 c0102 96 16 = true := by decide +kernel
theorem verify0102at112 : fitRange 1 0 2 c0102 112 16 = true := by decide +kernel
theorem verify0102at128 : fitRange 1 0 2 c0102 128 16 = true := by decide +kernel
theorem verify0102at144 : fitRange 1 0 2 c0102 144 16 = true := by decide +kernel
theorem verify0102at160 : fitRange 1 0 2 c0102 160 16 = true := by decide +kernel
theorem verify0102at176 : fitRange 1 0 2 c0102 176 16 = true := by decide +kernel
theorem verify0102at192 : fitRange 1 0 2 c0102 192 16 = true := by decide +kernel
theorem verify0102at208 : fitRange 1 0 2 c0102 208 16 = true := by decide +kernel
theorem verify0102at224 : fitRange 1 0 2 c0102 224 16 = true := by decide +kernel
theorem verify0102at240 : fitRange 1 0 2 c0102 240 16 = true := by decide +kernel
theorem verify0102at256 : fitRange 1 0 2 c0102 256 16 = true := by decide +kernel
theorem verify0102at272 : fitRange 1 0 2 c0102 272 8 = true := by decide +kernel

theorem whole0102 : fitRange 1 0 2 c0102 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0102at0 verify0102at16) (fit_append (x:=16) (y:=16) verify0102at32 verify0102at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0102at64 verify0102at80) (fit_append (x:=16) (y:=16) verify0102at96 verify0102at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0102at128 verify0102at144) (fit_append (x:=16) (y:=16) verify0102at160 verify0102at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0102at192 verify0102at208) (fit_append (x:=16) (y:=16) verify0102at224 verify0102at240)))) (fit_append (x:=16) (y:=8) verify0102at256 verify0102at272))
theorem count0102 : c0102.length = 280 := by decide +kernel

theorem fitted0102 : Fitted 1 0 2 EdenSix.c0102 := by
  have h : central 1 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 1 0 2 h) safe0102 whole0102 count0102 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0102
#print axioms EdenTri.Raw.fitted0102
