import TriRawFitBridge
import TriRawVerified
import TriRawAt0421
import S6Raw0421

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0421at0 : fitRange 4 2 1 c0421 0 16 = true := by decide +kernel
theorem verify0421at16 : fitRange 4 2 1 c0421 16 16 = true := by decide +kernel
theorem verify0421at32 : fitRange 4 2 1 c0421 32 16 = true := by decide +kernel
theorem verify0421at48 : fitRange 4 2 1 c0421 48 16 = true := by decide +kernel
theorem verify0421at64 : fitRange 4 2 1 c0421 64 16 = true := by decide +kernel
theorem verify0421at80 : fitRange 4 2 1 c0421 80 16 = true := by decide +kernel
theorem verify0421at96 : fitRange 4 2 1 c0421 96 16 = true := by decide +kernel
theorem verify0421at112 : fitRange 4 2 1 c0421 112 16 = true := by decide +kernel
theorem verify0421at128 : fitRange 4 2 1 c0421 128 16 = true := by decide +kernel
theorem verify0421at144 : fitRange 4 2 1 c0421 144 16 = true := by decide +kernel
theorem verify0421at160 : fitRange 4 2 1 c0421 160 16 = true := by decide +kernel
theorem verify0421at176 : fitRange 4 2 1 c0421 176 16 = true := by decide +kernel
theorem verify0421at192 : fitRange 4 2 1 c0421 192 16 = true := by decide +kernel
theorem verify0421at208 : fitRange 4 2 1 c0421 208 16 = true := by decide +kernel
theorem verify0421at224 : fitRange 4 2 1 c0421 224 16 = true := by decide +kernel
theorem verify0421at240 : fitRange 4 2 1 c0421 240 16 = true := by decide +kernel
theorem verify0421at256 : fitRange 4 2 1 c0421 256 16 = true := by decide +kernel
theorem verify0421at272 : fitRange 4 2 1 c0421 272 16 = true := by decide +kernel
theorem verify0421at288 : fitRange 4 2 1 c0421 288 4 = true := by decide +kernel

theorem whole0421 : fitRange 4 2 1 c0421 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0421at0 verify0421at16) (fit_append (x:=16) (y:=16) verify0421at32 verify0421at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0421at64 verify0421at80) (fit_append (x:=16) (y:=16) verify0421at96 verify0421at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0421at128 verify0421at144) (fit_append (x:=16) (y:=16) verify0421at160 verify0421at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0421at192 verify0421at208) (fit_append (x:=16) (y:=16) verify0421at224 verify0421at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0421at256 verify0421at272) verify0421at288))
theorem count0421 : c0421.length = 292 := by decide +kernel

theorem fitted0421 : Fitted 4 2 1 EdenSix.c0421 := by
  have h : central 4 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 4 2 1 h) safe0421 whole0421 count0421 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0421
#print axioms EdenTri.Raw.fitted0421
