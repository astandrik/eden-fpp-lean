import TriRawFitBridge
import TriRawVerified
import TriRawAt0310
import S6Raw0310

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0310at0 : fitRange 3 1 0 c0310 0 16 = true := by decide +kernel
theorem verify0310at16 : fitRange 3 1 0 c0310 16 16 = true := by decide +kernel
theorem verify0310at32 : fitRange 3 1 0 c0310 32 16 = true := by decide +kernel
theorem verify0310at48 : fitRange 3 1 0 c0310 48 16 = true := by decide +kernel
theorem verify0310at64 : fitRange 3 1 0 c0310 64 16 = true := by decide +kernel
theorem verify0310at80 : fitRange 3 1 0 c0310 80 16 = true := by decide +kernel
theorem verify0310at96 : fitRange 3 1 0 c0310 96 16 = true := by decide +kernel
theorem verify0310at112 : fitRange 3 1 0 c0310 112 16 = true := by decide +kernel
theorem verify0310at128 : fitRange 3 1 0 c0310 128 16 = true := by decide +kernel
theorem verify0310at144 : fitRange 3 1 0 c0310 144 16 = true := by decide +kernel
theorem verify0310at160 : fitRange 3 1 0 c0310 160 16 = true := by decide +kernel
theorem verify0310at176 : fitRange 3 1 0 c0310 176 16 = true := by decide +kernel
theorem verify0310at192 : fitRange 3 1 0 c0310 192 16 = true := by decide +kernel
theorem verify0310at208 : fitRange 3 1 0 c0310 208 16 = true := by decide +kernel
theorem verify0310at224 : fitRange 3 1 0 c0310 224 16 = true := by decide +kernel
theorem verify0310at240 : fitRange 3 1 0 c0310 240 16 = true := by decide +kernel
theorem verify0310at256 : fitRange 3 1 0 c0310 256 16 = true := by decide +kernel
theorem verify0310at272 : fitRange 3 1 0 c0310 272 16 = true := by decide +kernel

theorem whole0310 : fitRange 3 1 0 c0310 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0310at0 verify0310at16) (fit_append (x:=16) (y:=16) verify0310at32 verify0310at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0310at64 verify0310at80) (fit_append (x:=16) (y:=16) verify0310at96 verify0310at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0310at128 verify0310at144) (fit_append (x:=16) (y:=16) verify0310at160 verify0310at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0310at192 verify0310at208) (fit_append (x:=16) (y:=16) verify0310at224 verify0310at240)))) (fit_append (x:=16) (y:=16) verify0310at256 verify0310at272))
theorem count0310 : c0310.length = 288 := by decide +kernel

theorem fitted0310 : Fitted 3 1 0 EdenSix.c0310 := by
  have h : central 3 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 3 1 0 h) safe0310 whole0310 count0310 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0310
#print axioms EdenTri.Raw.fitted0310
