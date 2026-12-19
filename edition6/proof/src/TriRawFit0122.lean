import TriRawFitBridge
import TriRawVerified
import TriRawAt0122
import S6Raw0122

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0122at0 : fitRange 1 2 2 c0122 0 16 = true := by decide +kernel
theorem verify0122at16 : fitRange 1 2 2 c0122 16 16 = true := by decide +kernel
theorem verify0122at32 : fitRange 1 2 2 c0122 32 16 = true := by decide +kernel
theorem verify0122at48 : fitRange 1 2 2 c0122 48 16 = true := by decide +kernel
theorem verify0122at64 : fitRange 1 2 2 c0122 64 16 = true := by decide +kernel
theorem verify0122at80 : fitRange 1 2 2 c0122 80 16 = true := by decide +kernel
theorem verify0122at96 : fitRange 1 2 2 c0122 96 16 = true := by decide +kernel
theorem verify0122at112 : fitRange 1 2 2 c0122 112 16 = true := by decide +kernel
theorem verify0122at128 : fitRange 1 2 2 c0122 128 16 = true := by decide +kernel
theorem verify0122at144 : fitRange 1 2 2 c0122 144 16 = true := by decide +kernel
theorem verify0122at160 : fitRange 1 2 2 c0122 160 16 = true := by decide +kernel
theorem verify0122at176 : fitRange 1 2 2 c0122 176 16 = true := by decide +kernel
theorem verify0122at192 : fitRange 1 2 2 c0122 192 16 = true := by decide +kernel
theorem verify0122at208 : fitRange 1 2 2 c0122 208 16 = true := by decide +kernel
theorem verify0122at224 : fitRange 1 2 2 c0122 224 16 = true := by decide +kernel
theorem verify0122at240 : fitRange 1 2 2 c0122 240 16 = true := by decide +kernel
theorem verify0122at256 : fitRange 1 2 2 c0122 256 16 = true := by decide +kernel
theorem verify0122at272 : fitRange 1 2 2 c0122 272 8 = true := by decide +kernel

theorem whole0122 : fitRange 1 2 2 c0122 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0122at0 verify0122at16) (fit_append (x:=16) (y:=16) verify0122at32 verify0122at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0122at64 verify0122at80) (fit_append (x:=16) (y:=16) verify0122at96 verify0122at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0122at128 verify0122at144) (fit_append (x:=16) (y:=16) verify0122at160 verify0122at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0122at192 verify0122at208) (fit_append (x:=16) (y:=16) verify0122at224 verify0122at240)))) (fit_append (x:=16) (y:=8) verify0122at256 verify0122at272))
theorem count0122 : c0122.length = 280 := by decide +kernel

theorem fitted0122 : Fitted 1 2 2 EdenSix.c0122 := by
  have h : central 1 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 1 2 2 h) safe0122 whole0122 count0122 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0122
#print axioms EdenTri.Raw.fitted0122
