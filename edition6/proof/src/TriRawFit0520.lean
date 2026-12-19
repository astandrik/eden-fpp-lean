import TriRawFitBridge
import TriRawVerified
import TriRawAt0520
import S6Raw0520

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0520at0 : fitRange 5 2 0 c0520 0 16 = true := by decide +kernel
theorem verify0520at16 : fitRange 5 2 0 c0520 16 16 = true := by decide +kernel
theorem verify0520at32 : fitRange 5 2 0 c0520 32 16 = true := by decide +kernel
theorem verify0520at48 : fitRange 5 2 0 c0520 48 16 = true := by decide +kernel
theorem verify0520at64 : fitRange 5 2 0 c0520 64 16 = true := by decide +kernel
theorem verify0520at80 : fitRange 5 2 0 c0520 80 16 = true := by decide +kernel
theorem verify0520at96 : fitRange 5 2 0 c0520 96 16 = true := by decide +kernel
theorem verify0520at112 : fitRange 5 2 0 c0520 112 16 = true := by decide +kernel
theorem verify0520at128 : fitRange 5 2 0 c0520 128 16 = true := by decide +kernel
theorem verify0520at144 : fitRange 5 2 0 c0520 144 16 = true := by decide +kernel
theorem verify0520at160 : fitRange 5 2 0 c0520 160 16 = true := by decide +kernel
theorem verify0520at176 : fitRange 5 2 0 c0520 176 16 = true := by decide +kernel
theorem verify0520at192 : fitRange 5 2 0 c0520 192 16 = true := by decide +kernel
theorem verify0520at208 : fitRange 5 2 0 c0520 208 16 = true := by decide +kernel
theorem verify0520at224 : fitRange 5 2 0 c0520 224 16 = true := by decide +kernel
theorem verify0520at240 : fitRange 5 2 0 c0520 240 16 = true := by decide +kernel
theorem verify0520at256 : fitRange 5 2 0 c0520 256 16 = true := by decide +kernel
theorem verify0520at272 : fitRange 5 2 0 c0520 272 16 = true := by decide +kernel
theorem verify0520at288 : fitRange 5 2 0 c0520 288 8 = true := by decide +kernel

theorem whole0520 : fitRange 5 2 0 c0520 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0520at0 verify0520at16) (fit_append (x:=16) (y:=16) verify0520at32 verify0520at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0520at64 verify0520at80) (fit_append (x:=16) (y:=16) verify0520at96 verify0520at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0520at128 verify0520at144) (fit_append (x:=16) (y:=16) verify0520at160 verify0520at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0520at192 verify0520at208) (fit_append (x:=16) (y:=16) verify0520at224 verify0520at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0520at256 verify0520at272) verify0520at288))
theorem count0520 : c0520.length = 296 := by decide +kernel

theorem fitted0520 : Fitted 5 2 0 EdenSix.c0520 := by
  have h : central 5 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 5 2 0 h) safe0520 whole0520 count0520 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0520
#print axioms EdenTri.Raw.fitted0520
