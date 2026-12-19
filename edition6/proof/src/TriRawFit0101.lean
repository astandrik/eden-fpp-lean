import TriRawFitBridge
import TriRawVerified
import TriRawAt0101
import S6Raw0101

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0101at0 : fitRange 1 0 1 c0101 0 16 = true := by decide +kernel
theorem verify0101at16 : fitRange 1 0 1 c0101 16 16 = true := by decide +kernel
theorem verify0101at32 : fitRange 1 0 1 c0101 32 16 = true := by decide +kernel
theorem verify0101at48 : fitRange 1 0 1 c0101 48 16 = true := by decide +kernel
theorem verify0101at64 : fitRange 1 0 1 c0101 64 16 = true := by decide +kernel
theorem verify0101at80 : fitRange 1 0 1 c0101 80 16 = true := by decide +kernel
theorem verify0101at96 : fitRange 1 0 1 c0101 96 16 = true := by decide +kernel
theorem verify0101at112 : fitRange 1 0 1 c0101 112 16 = true := by decide +kernel
theorem verify0101at128 : fitRange 1 0 1 c0101 128 16 = true := by decide +kernel
theorem verify0101at144 : fitRange 1 0 1 c0101 144 16 = true := by decide +kernel
theorem verify0101at160 : fitRange 1 0 1 c0101 160 16 = true := by decide +kernel
theorem verify0101at176 : fitRange 1 0 1 c0101 176 16 = true := by decide +kernel
theorem verify0101at192 : fitRange 1 0 1 c0101 192 16 = true := by decide +kernel
theorem verify0101at208 : fitRange 1 0 1 c0101 208 16 = true := by decide +kernel
theorem verify0101at224 : fitRange 1 0 1 c0101 224 16 = true := by decide +kernel
theorem verify0101at240 : fitRange 1 0 1 c0101 240 16 = true := by decide +kernel
theorem verify0101at256 : fitRange 1 0 1 c0101 256 16 = true := by decide +kernel
theorem verify0101at272 : fitRange 1 0 1 c0101 272 8 = true := by decide +kernel

theorem whole0101 : fitRange 1 0 1 c0101 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0101at0 verify0101at16) (fit_append (x:=16) (y:=16) verify0101at32 verify0101at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0101at64 verify0101at80) (fit_append (x:=16) (y:=16) verify0101at96 verify0101at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0101at128 verify0101at144) (fit_append (x:=16) (y:=16) verify0101at160 verify0101at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0101at192 verify0101at208) (fit_append (x:=16) (y:=16) verify0101at224 verify0101at240)))) (fit_append (x:=16) (y:=8) verify0101at256 verify0101at272))
theorem count0101 : c0101.length = 280 := by decide +kernel

theorem fitted0101 : Fitted 1 0 1 EdenSix.c0101 := by
  have h : central 1 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 1 0 1 h) safe0101 whole0101 count0101 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0101
#print axioms EdenTri.Raw.fitted0101
