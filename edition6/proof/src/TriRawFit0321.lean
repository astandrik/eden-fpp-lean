import TriRawFitBridge
import TriRawVerified
import TriRawAt0321
import S6Raw0321

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0321at0 : fitRange 3 2 1 c0321 0 16 = true := by decide +kernel
theorem verify0321at16 : fitRange 3 2 1 c0321 16 16 = true := by decide +kernel
theorem verify0321at32 : fitRange 3 2 1 c0321 32 16 = true := by decide +kernel
theorem verify0321at48 : fitRange 3 2 1 c0321 48 16 = true := by decide +kernel
theorem verify0321at64 : fitRange 3 2 1 c0321 64 16 = true := by decide +kernel
theorem verify0321at80 : fitRange 3 2 1 c0321 80 16 = true := by decide +kernel
theorem verify0321at96 : fitRange 3 2 1 c0321 96 16 = true := by decide +kernel
theorem verify0321at112 : fitRange 3 2 1 c0321 112 16 = true := by decide +kernel
theorem verify0321at128 : fitRange 3 2 1 c0321 128 16 = true := by decide +kernel
theorem verify0321at144 : fitRange 3 2 1 c0321 144 16 = true := by decide +kernel
theorem verify0321at160 : fitRange 3 2 1 c0321 160 16 = true := by decide +kernel
theorem verify0321at176 : fitRange 3 2 1 c0321 176 16 = true := by decide +kernel
theorem verify0321at192 : fitRange 3 2 1 c0321 192 16 = true := by decide +kernel
theorem verify0321at208 : fitRange 3 2 1 c0321 208 16 = true := by decide +kernel
theorem verify0321at224 : fitRange 3 2 1 c0321 224 16 = true := by decide +kernel
theorem verify0321at240 : fitRange 3 2 1 c0321 240 16 = true := by decide +kernel
theorem verify0321at256 : fitRange 3 2 1 c0321 256 16 = true := by decide +kernel
theorem verify0321at272 : fitRange 3 2 1 c0321 272 16 = true := by decide +kernel

theorem whole0321 : fitRange 3 2 1 c0321 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0321at0 verify0321at16) (fit_append (x:=16) (y:=16) verify0321at32 verify0321at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0321at64 verify0321at80) (fit_append (x:=16) (y:=16) verify0321at96 verify0321at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0321at128 verify0321at144) (fit_append (x:=16) (y:=16) verify0321at160 verify0321at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0321at192 verify0321at208) (fit_append (x:=16) (y:=16) verify0321at224 verify0321at240)))) (fit_append (x:=16) (y:=16) verify0321at256 verify0321at272))
theorem count0321 : c0321.length = 288 := by decide +kernel

theorem fitted0321 : Fitted 3 2 1 EdenSix.c0321 := by
  have h : central 3 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 3 2 1 h) safe0321 whole0321 count0321 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0321
#print axioms EdenTri.Raw.fitted0321
