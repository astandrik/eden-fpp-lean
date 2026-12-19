import TriRawFitBridge
import TriRawVerified
import TriRawAt0201
import S6Raw0201

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0201at0 : fitRange 2 0 1 c0201 0 16 = true := by decide +kernel
theorem verify0201at16 : fitRange 2 0 1 c0201 16 16 = true := by decide +kernel
theorem verify0201at32 : fitRange 2 0 1 c0201 32 16 = true := by decide +kernel
theorem verify0201at48 : fitRange 2 0 1 c0201 48 16 = true := by decide +kernel
theorem verify0201at64 : fitRange 2 0 1 c0201 64 16 = true := by decide +kernel
theorem verify0201at80 : fitRange 2 0 1 c0201 80 16 = true := by decide +kernel
theorem verify0201at96 : fitRange 2 0 1 c0201 96 16 = true := by decide +kernel
theorem verify0201at112 : fitRange 2 0 1 c0201 112 16 = true := by decide +kernel
theorem verify0201at128 : fitRange 2 0 1 c0201 128 16 = true := by decide +kernel
theorem verify0201at144 : fitRange 2 0 1 c0201 144 16 = true := by decide +kernel
theorem verify0201at160 : fitRange 2 0 1 c0201 160 16 = true := by decide +kernel
theorem verify0201at176 : fitRange 2 0 1 c0201 176 16 = true := by decide +kernel
theorem verify0201at192 : fitRange 2 0 1 c0201 192 16 = true := by decide +kernel
theorem verify0201at208 : fitRange 2 0 1 c0201 208 16 = true := by decide +kernel
theorem verify0201at224 : fitRange 2 0 1 c0201 224 16 = true := by decide +kernel
theorem verify0201at240 : fitRange 2 0 1 c0201 240 16 = true := by decide +kernel
theorem verify0201at256 : fitRange 2 0 1 c0201 256 16 = true := by decide +kernel
theorem verify0201at272 : fitRange 2 0 1 c0201 272 12 = true := by decide +kernel

theorem whole0201 : fitRange 2 0 1 c0201 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0201at0 verify0201at16) (fit_append (x:=16) (y:=16) verify0201at32 verify0201at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0201at64 verify0201at80) (fit_append (x:=16) (y:=16) verify0201at96 verify0201at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0201at128 verify0201at144) (fit_append (x:=16) (y:=16) verify0201at160 verify0201at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0201at192 verify0201at208) (fit_append (x:=16) (y:=16) verify0201at224 verify0201at240)))) (fit_append (x:=16) (y:=12) verify0201at256 verify0201at272))
theorem count0201 : c0201.length = 284 := by decide +kernel

theorem fitted0201 : Fitted 2 0 1 EdenSix.c0201 := by
  have h : central 2 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 2 0 1 h) safe0201 whole0201 count0201 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0201
#print axioms EdenTri.Raw.fitted0201
