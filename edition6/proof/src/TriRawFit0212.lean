import TriRawFitBridge
import TriRawVerified
import TriRawAt0212
import S6Raw0212

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0212at0 : fitRange 2 1 2 c0212 0 16 = true := by decide +kernel
theorem verify0212at16 : fitRange 2 1 2 c0212 16 16 = true := by decide +kernel
theorem verify0212at32 : fitRange 2 1 2 c0212 32 16 = true := by decide +kernel
theorem verify0212at48 : fitRange 2 1 2 c0212 48 16 = true := by decide +kernel
theorem verify0212at64 : fitRange 2 1 2 c0212 64 16 = true := by decide +kernel
theorem verify0212at80 : fitRange 2 1 2 c0212 80 16 = true := by decide +kernel
theorem verify0212at96 : fitRange 2 1 2 c0212 96 16 = true := by decide +kernel
theorem verify0212at112 : fitRange 2 1 2 c0212 112 16 = true := by decide +kernel
theorem verify0212at128 : fitRange 2 1 2 c0212 128 16 = true := by decide +kernel
theorem verify0212at144 : fitRange 2 1 2 c0212 144 16 = true := by decide +kernel
theorem verify0212at160 : fitRange 2 1 2 c0212 160 16 = true := by decide +kernel
theorem verify0212at176 : fitRange 2 1 2 c0212 176 16 = true := by decide +kernel
theorem verify0212at192 : fitRange 2 1 2 c0212 192 16 = true := by decide +kernel
theorem verify0212at208 : fitRange 2 1 2 c0212 208 16 = true := by decide +kernel
theorem verify0212at224 : fitRange 2 1 2 c0212 224 16 = true := by decide +kernel
theorem verify0212at240 : fitRange 2 1 2 c0212 240 16 = true := by decide +kernel
theorem verify0212at256 : fitRange 2 1 2 c0212 256 16 = true := by decide +kernel
theorem verify0212at272 : fitRange 2 1 2 c0212 272 12 = true := by decide +kernel

theorem whole0212 : fitRange 2 1 2 c0212 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0212at0 verify0212at16) (fit_append (x:=16) (y:=16) verify0212at32 verify0212at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0212at64 verify0212at80) (fit_append (x:=16) (y:=16) verify0212at96 verify0212at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0212at128 verify0212at144) (fit_append (x:=16) (y:=16) verify0212at160 verify0212at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0212at192 verify0212at208) (fit_append (x:=16) (y:=16) verify0212at224 verify0212at240)))) (fit_append (x:=16) (y:=12) verify0212at256 verify0212at272))
theorem count0212 : c0212.length = 284 := by decide +kernel

theorem fitted0212 : Fitted 2 1 2 EdenSix.c0212 := by
  have h : central 2 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 2 1 2 h) safe0212 whole0212 count0212 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0212
#print axioms EdenTri.Raw.fitted0212
