import TriRawFitBridge
import TriRawVerified
import TriRawAt0200
import S6Raw0200

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0200at0 : fitRange 2 0 0 c0200 0 16 = true := by decide +kernel
theorem verify0200at16 : fitRange 2 0 0 c0200 16 16 = true := by decide +kernel
theorem verify0200at32 : fitRange 2 0 0 c0200 32 16 = true := by decide +kernel
theorem verify0200at48 : fitRange 2 0 0 c0200 48 16 = true := by decide +kernel
theorem verify0200at64 : fitRange 2 0 0 c0200 64 16 = true := by decide +kernel
theorem verify0200at80 : fitRange 2 0 0 c0200 80 16 = true := by decide +kernel
theorem verify0200at96 : fitRange 2 0 0 c0200 96 16 = true := by decide +kernel
theorem verify0200at112 : fitRange 2 0 0 c0200 112 16 = true := by decide +kernel
theorem verify0200at128 : fitRange 2 0 0 c0200 128 16 = true := by decide +kernel
theorem verify0200at144 : fitRange 2 0 0 c0200 144 16 = true := by decide +kernel
theorem verify0200at160 : fitRange 2 0 0 c0200 160 16 = true := by decide +kernel
theorem verify0200at176 : fitRange 2 0 0 c0200 176 16 = true := by decide +kernel
theorem verify0200at192 : fitRange 2 0 0 c0200 192 16 = true := by decide +kernel
theorem verify0200at208 : fitRange 2 0 0 c0200 208 16 = true := by decide +kernel
theorem verify0200at224 : fitRange 2 0 0 c0200 224 16 = true := by decide +kernel
theorem verify0200at240 : fitRange 2 0 0 c0200 240 16 = true := by decide +kernel
theorem verify0200at256 : fitRange 2 0 0 c0200 256 16 = true := by decide +kernel
theorem verify0200at272 : fitRange 2 0 0 c0200 272 12 = true := by decide +kernel

theorem whole0200 : fitRange 2 0 0 c0200 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0200at0 verify0200at16) (fit_append (x:=16) (y:=16) verify0200at32 verify0200at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0200at64 verify0200at80) (fit_append (x:=16) (y:=16) verify0200at96 verify0200at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0200at128 verify0200at144) (fit_append (x:=16) (y:=16) verify0200at160 verify0200at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0200at192 verify0200at208) (fit_append (x:=16) (y:=16) verify0200at224 verify0200at240)))) (fit_append (x:=16) (y:=12) verify0200at256 verify0200at272))
theorem count0200 : c0200.length = 284 := by decide +kernel

theorem fitted0200 : Fitted 2 0 0 EdenSix.c0200 := by
  have h : central 2 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 2 0 0 h) safe0200 whole0200 count0200 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0200
#print axioms EdenTri.Raw.fitted0200
