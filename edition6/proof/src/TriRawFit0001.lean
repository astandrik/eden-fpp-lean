import TriRawFitBridge
import TriRawVerified
import TriRawAt0001
import S6Raw0001

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0001at0 : fitRange 0 0 1 c0001 0 16 = true := by decide +kernel
theorem verify0001at16 : fitRange 0 0 1 c0001 16 16 = true := by decide +kernel
theorem verify0001at32 : fitRange 0 0 1 c0001 32 16 = true := by decide +kernel
theorem verify0001at48 : fitRange 0 0 1 c0001 48 16 = true := by decide +kernel
theorem verify0001at64 : fitRange 0 0 1 c0001 64 16 = true := by decide +kernel
theorem verify0001at80 : fitRange 0 0 1 c0001 80 16 = true := by decide +kernel
theorem verify0001at96 : fitRange 0 0 1 c0001 96 16 = true := by decide +kernel
theorem verify0001at112 : fitRange 0 0 1 c0001 112 16 = true := by decide +kernel
theorem verify0001at128 : fitRange 0 0 1 c0001 128 16 = true := by decide +kernel
theorem verify0001at144 : fitRange 0 0 1 c0001 144 16 = true := by decide +kernel
theorem verify0001at160 : fitRange 0 0 1 c0001 160 16 = true := by decide +kernel
theorem verify0001at176 : fitRange 0 0 1 c0001 176 16 = true := by decide +kernel
theorem verify0001at192 : fitRange 0 0 1 c0001 192 16 = true := by decide +kernel
theorem verify0001at208 : fitRange 0 0 1 c0001 208 16 = true := by decide +kernel
theorem verify0001at224 : fitRange 0 0 1 c0001 224 16 = true := by decide +kernel
theorem verify0001at240 : fitRange 0 0 1 c0001 240 16 = true := by decide +kernel
theorem verify0001at256 : fitRange 0 0 1 c0001 256 16 = true := by decide +kernel
theorem verify0001at272 : fitRange 0 0 1 c0001 272 4 = true := by decide +kernel

theorem whole0001 : fitRange 0 0 1 c0001 0 276 = true :=
  (fit_append (x:=256) (y:=20) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0001at0 verify0001at16) (fit_append (x:=16) (y:=16) verify0001at32 verify0001at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0001at64 verify0001at80) (fit_append (x:=16) (y:=16) verify0001at96 verify0001at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0001at128 verify0001at144) (fit_append (x:=16) (y:=16) verify0001at160 verify0001at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0001at192 verify0001at208) (fit_append (x:=16) (y:=16) verify0001at224 verify0001at240)))) (fit_append (x:=16) (y:=4) verify0001at256 verify0001at272))
theorem count0001 : c0001.length = 276 := by decide +kernel

theorem fitted0001 : Fitted 0 0 1 EdenSix.c0001 := by
  have h : central 0 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 0 0 1 h) safe0001 whole0001 count0001 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0001
#print axioms EdenTri.Raw.fitted0001
