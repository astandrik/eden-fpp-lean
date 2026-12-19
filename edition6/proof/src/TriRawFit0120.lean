import TriRawFitBridge
import TriRawVerified
import TriRawAt0120
import S6Raw0120

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0120at0 : fitRange 1 2 0 c0120 0 16 = true := by decide +kernel
theorem verify0120at16 : fitRange 1 2 0 c0120 16 16 = true := by decide +kernel
theorem verify0120at32 : fitRange 1 2 0 c0120 32 16 = true := by decide +kernel
theorem verify0120at48 : fitRange 1 2 0 c0120 48 16 = true := by decide +kernel
theorem verify0120at64 : fitRange 1 2 0 c0120 64 16 = true := by decide +kernel
theorem verify0120at80 : fitRange 1 2 0 c0120 80 16 = true := by decide +kernel
theorem verify0120at96 : fitRange 1 2 0 c0120 96 16 = true := by decide +kernel
theorem verify0120at112 : fitRange 1 2 0 c0120 112 16 = true := by decide +kernel
theorem verify0120at128 : fitRange 1 2 0 c0120 128 16 = true := by decide +kernel
theorem verify0120at144 : fitRange 1 2 0 c0120 144 16 = true := by decide +kernel
theorem verify0120at160 : fitRange 1 2 0 c0120 160 16 = true := by decide +kernel
theorem verify0120at176 : fitRange 1 2 0 c0120 176 16 = true := by decide +kernel
theorem verify0120at192 : fitRange 1 2 0 c0120 192 16 = true := by decide +kernel
theorem verify0120at208 : fitRange 1 2 0 c0120 208 16 = true := by decide +kernel
theorem verify0120at224 : fitRange 1 2 0 c0120 224 16 = true := by decide +kernel
theorem verify0120at240 : fitRange 1 2 0 c0120 240 16 = true := by decide +kernel
theorem verify0120at256 : fitRange 1 2 0 c0120 256 16 = true := by decide +kernel
theorem verify0120at272 : fitRange 1 2 0 c0120 272 8 = true := by decide +kernel

theorem whole0120 : fitRange 1 2 0 c0120 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0120at0 verify0120at16) (fit_append (x:=16) (y:=16) verify0120at32 verify0120at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0120at64 verify0120at80) (fit_append (x:=16) (y:=16) verify0120at96 verify0120at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0120at128 verify0120at144) (fit_append (x:=16) (y:=16) verify0120at160 verify0120at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0120at192 verify0120at208) (fit_append (x:=16) (y:=16) verify0120at224 verify0120at240)))) (fit_append (x:=16) (y:=8) verify0120at256 verify0120at272))
theorem count0120 : c0120.length = 280 := by decide +kernel

theorem fitted0120 : Fitted 1 2 0 EdenSix.c0120 := by
  have h : central 1 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 1 2 0 h) safe0120 whole0120 count0120 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0120
#print axioms EdenTri.Raw.fitted0120
