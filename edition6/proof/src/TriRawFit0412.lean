import TriRawFitBridge
import TriRawVerified
import TriRawAt0412
import S6Raw0412

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0412at0 : fitRange 4 1 2 c0412 0 16 = true := by decide +kernel
theorem verify0412at16 : fitRange 4 1 2 c0412 16 16 = true := by decide +kernel
theorem verify0412at32 : fitRange 4 1 2 c0412 32 16 = true := by decide +kernel
theorem verify0412at48 : fitRange 4 1 2 c0412 48 16 = true := by decide +kernel
theorem verify0412at64 : fitRange 4 1 2 c0412 64 16 = true := by decide +kernel
theorem verify0412at80 : fitRange 4 1 2 c0412 80 16 = true := by decide +kernel
theorem verify0412at96 : fitRange 4 1 2 c0412 96 16 = true := by decide +kernel
theorem verify0412at112 : fitRange 4 1 2 c0412 112 16 = true := by decide +kernel
theorem verify0412at128 : fitRange 4 1 2 c0412 128 16 = true := by decide +kernel
theorem verify0412at144 : fitRange 4 1 2 c0412 144 16 = true := by decide +kernel
theorem verify0412at160 : fitRange 4 1 2 c0412 160 16 = true := by decide +kernel
theorem verify0412at176 : fitRange 4 1 2 c0412 176 16 = true := by decide +kernel
theorem verify0412at192 : fitRange 4 1 2 c0412 192 16 = true := by decide +kernel
theorem verify0412at208 : fitRange 4 1 2 c0412 208 16 = true := by decide +kernel
theorem verify0412at224 : fitRange 4 1 2 c0412 224 16 = true := by decide +kernel
theorem verify0412at240 : fitRange 4 1 2 c0412 240 16 = true := by decide +kernel
theorem verify0412at256 : fitRange 4 1 2 c0412 256 16 = true := by decide +kernel
theorem verify0412at272 : fitRange 4 1 2 c0412 272 16 = true := by decide +kernel
theorem verify0412at288 : fitRange 4 1 2 c0412 288 4 = true := by decide +kernel

theorem whole0412 : fitRange 4 1 2 c0412 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0412at0 verify0412at16) (fit_append (x:=16) (y:=16) verify0412at32 verify0412at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0412at64 verify0412at80) (fit_append (x:=16) (y:=16) verify0412at96 verify0412at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0412at128 verify0412at144) (fit_append (x:=16) (y:=16) verify0412at160 verify0412at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0412at192 verify0412at208) (fit_append (x:=16) (y:=16) verify0412at224 verify0412at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0412at256 verify0412at272) verify0412at288))
theorem count0412 : c0412.length = 292 := by decide +kernel

theorem fitted0412 : Fitted 4 1 2 EdenSix.c0412 := by
  have h : central 4 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 4 1 2 h) safe0412 whole0412 count0412 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0412
#print axioms EdenTri.Raw.fitted0412
