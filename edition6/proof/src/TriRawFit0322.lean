import TriRawFitBridge
import TriRawVerified
import TriRawAt0322
import S6Raw0322

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0322at0 : fitRange 3 2 2 c0322 0 16 = true := by decide +kernel
theorem verify0322at16 : fitRange 3 2 2 c0322 16 16 = true := by decide +kernel
theorem verify0322at32 : fitRange 3 2 2 c0322 32 16 = true := by decide +kernel
theorem verify0322at48 : fitRange 3 2 2 c0322 48 16 = true := by decide +kernel
theorem verify0322at64 : fitRange 3 2 2 c0322 64 16 = true := by decide +kernel
theorem verify0322at80 : fitRange 3 2 2 c0322 80 16 = true := by decide +kernel
theorem verify0322at96 : fitRange 3 2 2 c0322 96 16 = true := by decide +kernel
theorem verify0322at112 : fitRange 3 2 2 c0322 112 16 = true := by decide +kernel
theorem verify0322at128 : fitRange 3 2 2 c0322 128 16 = true := by decide +kernel
theorem verify0322at144 : fitRange 3 2 2 c0322 144 16 = true := by decide +kernel
theorem verify0322at160 : fitRange 3 2 2 c0322 160 16 = true := by decide +kernel
theorem verify0322at176 : fitRange 3 2 2 c0322 176 16 = true := by decide +kernel
theorem verify0322at192 : fitRange 3 2 2 c0322 192 16 = true := by decide +kernel
theorem verify0322at208 : fitRange 3 2 2 c0322 208 16 = true := by decide +kernel
theorem verify0322at224 : fitRange 3 2 2 c0322 224 16 = true := by decide +kernel
theorem verify0322at240 : fitRange 3 2 2 c0322 240 16 = true := by decide +kernel
theorem verify0322at256 : fitRange 3 2 2 c0322 256 16 = true := by decide +kernel
theorem verify0322at272 : fitRange 3 2 2 c0322 272 16 = true := by decide +kernel

theorem whole0322 : fitRange 3 2 2 c0322 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0322at0 verify0322at16) (fit_append (x:=16) (y:=16) verify0322at32 verify0322at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0322at64 verify0322at80) (fit_append (x:=16) (y:=16) verify0322at96 verify0322at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0322at128 verify0322at144) (fit_append (x:=16) (y:=16) verify0322at160 verify0322at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0322at192 verify0322at208) (fit_append (x:=16) (y:=16) verify0322at224 verify0322at240)))) (fit_append (x:=16) (y:=16) verify0322at256 verify0322at272))
theorem count0322 : c0322.length = 288 := by decide +kernel

theorem fitted0322 : Fitted 3 2 2 EdenSix.c0322 := by
  have h : central 3 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 3 2 2 h) safe0322 whole0322 count0322 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0322
#print axioms EdenTri.Raw.fitted0322
