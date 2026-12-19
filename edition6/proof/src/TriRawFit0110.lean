import TriRawFitBridge
import TriRawVerified
import TriRawAt0110
import S6Raw0110

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0110at0 : fitRange 1 1 0 c0110 0 16 = true := by decide +kernel
theorem verify0110at16 : fitRange 1 1 0 c0110 16 16 = true := by decide +kernel
theorem verify0110at32 : fitRange 1 1 0 c0110 32 16 = true := by decide +kernel
theorem verify0110at48 : fitRange 1 1 0 c0110 48 16 = true := by decide +kernel
theorem verify0110at64 : fitRange 1 1 0 c0110 64 16 = true := by decide +kernel
theorem verify0110at80 : fitRange 1 1 0 c0110 80 16 = true := by decide +kernel
theorem verify0110at96 : fitRange 1 1 0 c0110 96 16 = true := by decide +kernel
theorem verify0110at112 : fitRange 1 1 0 c0110 112 16 = true := by decide +kernel
theorem verify0110at128 : fitRange 1 1 0 c0110 128 16 = true := by decide +kernel
theorem verify0110at144 : fitRange 1 1 0 c0110 144 16 = true := by decide +kernel
theorem verify0110at160 : fitRange 1 1 0 c0110 160 16 = true := by decide +kernel
theorem verify0110at176 : fitRange 1 1 0 c0110 176 16 = true := by decide +kernel
theorem verify0110at192 : fitRange 1 1 0 c0110 192 16 = true := by decide +kernel
theorem verify0110at208 : fitRange 1 1 0 c0110 208 16 = true := by decide +kernel
theorem verify0110at224 : fitRange 1 1 0 c0110 224 16 = true := by decide +kernel
theorem verify0110at240 : fitRange 1 1 0 c0110 240 16 = true := by decide +kernel
theorem verify0110at256 : fitRange 1 1 0 c0110 256 16 = true := by decide +kernel
theorem verify0110at272 : fitRange 1 1 0 c0110 272 8 = true := by decide +kernel

theorem whole0110 : fitRange 1 1 0 c0110 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0110at0 verify0110at16) (fit_append (x:=16) (y:=16) verify0110at32 verify0110at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0110at64 verify0110at80) (fit_append (x:=16) (y:=16) verify0110at96 verify0110at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0110at128 verify0110at144) (fit_append (x:=16) (y:=16) verify0110at160 verify0110at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0110at192 verify0110at208) (fit_append (x:=16) (y:=16) verify0110at224 verify0110at240)))) (fit_append (x:=16) (y:=8) verify0110at256 verify0110at272))
theorem count0110 : c0110.length = 280 := by decide +kernel

theorem fitted0110 : Fitted 1 1 0 EdenSix.c0110 := by
  have h : central 1 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 1 1 0 h) safe0110 whole0110 count0110 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0110
#print axioms EdenTri.Raw.fitted0110
