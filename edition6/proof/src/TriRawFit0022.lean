import TriRawFitBridge
import TriRawVerified
import TriRawAt0022
import S6Raw0022

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0022at0 : fitRange 0 2 2 c0022 0 16 = true := by decide +kernel
theorem verify0022at16 : fitRange 0 2 2 c0022 16 16 = true := by decide +kernel
theorem verify0022at32 : fitRange 0 2 2 c0022 32 16 = true := by decide +kernel
theorem verify0022at48 : fitRange 0 2 2 c0022 48 16 = true := by decide +kernel
theorem verify0022at64 : fitRange 0 2 2 c0022 64 16 = true := by decide +kernel
theorem verify0022at80 : fitRange 0 2 2 c0022 80 16 = true := by decide +kernel
theorem verify0022at96 : fitRange 0 2 2 c0022 96 16 = true := by decide +kernel
theorem verify0022at112 : fitRange 0 2 2 c0022 112 16 = true := by decide +kernel
theorem verify0022at128 : fitRange 0 2 2 c0022 128 16 = true := by decide +kernel
theorem verify0022at144 : fitRange 0 2 2 c0022 144 16 = true := by decide +kernel
theorem verify0022at160 : fitRange 0 2 2 c0022 160 16 = true := by decide +kernel
theorem verify0022at176 : fitRange 0 2 2 c0022 176 16 = true := by decide +kernel
theorem verify0022at192 : fitRange 0 2 2 c0022 192 16 = true := by decide +kernel
theorem verify0022at208 : fitRange 0 2 2 c0022 208 16 = true := by decide +kernel
theorem verify0022at224 : fitRange 0 2 2 c0022 224 16 = true := by decide +kernel
theorem verify0022at240 : fitRange 0 2 2 c0022 240 16 = true := by decide +kernel
theorem verify0022at256 : fitRange 0 2 2 c0022 256 16 = true := by decide +kernel
theorem verify0022at272 : fitRange 0 2 2 c0022 272 4 = true := by decide +kernel

theorem whole0022 : fitRange 0 2 2 c0022 0 276 = true :=
  (fit_append (x:=256) (y:=20) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0022at0 verify0022at16) (fit_append (x:=16) (y:=16) verify0022at32 verify0022at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0022at64 verify0022at80) (fit_append (x:=16) (y:=16) verify0022at96 verify0022at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0022at128 verify0022at144) (fit_append (x:=16) (y:=16) verify0022at160 verify0022at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0022at192 verify0022at208) (fit_append (x:=16) (y:=16) verify0022at224 verify0022at240)))) (fit_append (x:=16) (y:=4) verify0022at256 verify0022at272))
theorem count0022 : c0022.length = 276 := by decide +kernel

theorem fitted0022 : Fitted 0 2 2 EdenSix.c0022 := by
  have h : central 0 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 0 2 2 h) safe0022 whole0022 count0022 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0022
#print axioms EdenTri.Raw.fitted0022
