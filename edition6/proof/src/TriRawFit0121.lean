import TriRawFitBridge
import TriRawVerified
import TriRawAt0121
import S6Raw0121

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0121at0 : fitRange 1 2 1 c0121 0 16 = true := by decide +kernel
theorem verify0121at16 : fitRange 1 2 1 c0121 16 16 = true := by decide +kernel
theorem verify0121at32 : fitRange 1 2 1 c0121 32 16 = true := by decide +kernel
theorem verify0121at48 : fitRange 1 2 1 c0121 48 16 = true := by decide +kernel
theorem verify0121at64 : fitRange 1 2 1 c0121 64 16 = true := by decide +kernel
theorem verify0121at80 : fitRange 1 2 1 c0121 80 16 = true := by decide +kernel
theorem verify0121at96 : fitRange 1 2 1 c0121 96 16 = true := by decide +kernel
theorem verify0121at112 : fitRange 1 2 1 c0121 112 16 = true := by decide +kernel
theorem verify0121at128 : fitRange 1 2 1 c0121 128 16 = true := by decide +kernel
theorem verify0121at144 : fitRange 1 2 1 c0121 144 16 = true := by decide +kernel
theorem verify0121at160 : fitRange 1 2 1 c0121 160 16 = true := by decide +kernel
theorem verify0121at176 : fitRange 1 2 1 c0121 176 16 = true := by decide +kernel
theorem verify0121at192 : fitRange 1 2 1 c0121 192 16 = true := by decide +kernel
theorem verify0121at208 : fitRange 1 2 1 c0121 208 16 = true := by decide +kernel
theorem verify0121at224 : fitRange 1 2 1 c0121 224 16 = true := by decide +kernel
theorem verify0121at240 : fitRange 1 2 1 c0121 240 16 = true := by decide +kernel
theorem verify0121at256 : fitRange 1 2 1 c0121 256 16 = true := by decide +kernel
theorem verify0121at272 : fitRange 1 2 1 c0121 272 8 = true := by decide +kernel

theorem whole0121 : fitRange 1 2 1 c0121 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0121at0 verify0121at16) (fit_append (x:=16) (y:=16) verify0121at32 verify0121at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0121at64 verify0121at80) (fit_append (x:=16) (y:=16) verify0121at96 verify0121at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0121at128 verify0121at144) (fit_append (x:=16) (y:=16) verify0121at160 verify0121at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0121at192 verify0121at208) (fit_append (x:=16) (y:=16) verify0121at224 verify0121at240)))) (fit_append (x:=16) (y:=8) verify0121at256 verify0121at272))
theorem count0121 : c0121.length = 280 := by decide +kernel

theorem fitted0121 : Fitted 1 2 1 EdenSix.c0121 := by
  have h : central 1 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 1 2 1 h) safe0121 whole0121 count0121 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0121
#print axioms EdenTri.Raw.fitted0121
