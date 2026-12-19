import TriRawFitBridge
import TriRawVerified
import TriRawAt0502
import S6Raw0502

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0502at0 : fitRange 5 0 2 c0502 0 16 = true := by decide +kernel
theorem verify0502at16 : fitRange 5 0 2 c0502 16 16 = true := by decide +kernel
theorem verify0502at32 : fitRange 5 0 2 c0502 32 16 = true := by decide +kernel
theorem verify0502at48 : fitRange 5 0 2 c0502 48 16 = true := by decide +kernel
theorem verify0502at64 : fitRange 5 0 2 c0502 64 16 = true := by decide +kernel
theorem verify0502at80 : fitRange 5 0 2 c0502 80 16 = true := by decide +kernel
theorem verify0502at96 : fitRange 5 0 2 c0502 96 16 = true := by decide +kernel
theorem verify0502at112 : fitRange 5 0 2 c0502 112 16 = true := by decide +kernel
theorem verify0502at128 : fitRange 5 0 2 c0502 128 16 = true := by decide +kernel
theorem verify0502at144 : fitRange 5 0 2 c0502 144 16 = true := by decide +kernel
theorem verify0502at160 : fitRange 5 0 2 c0502 160 16 = true := by decide +kernel
theorem verify0502at176 : fitRange 5 0 2 c0502 176 16 = true := by decide +kernel
theorem verify0502at192 : fitRange 5 0 2 c0502 192 16 = true := by decide +kernel
theorem verify0502at208 : fitRange 5 0 2 c0502 208 16 = true := by decide +kernel
theorem verify0502at224 : fitRange 5 0 2 c0502 224 16 = true := by decide +kernel
theorem verify0502at240 : fitRange 5 0 2 c0502 240 16 = true := by decide +kernel
theorem verify0502at256 : fitRange 5 0 2 c0502 256 16 = true := by decide +kernel
theorem verify0502at272 : fitRange 5 0 2 c0502 272 16 = true := by decide +kernel
theorem verify0502at288 : fitRange 5 0 2 c0502 288 8 = true := by decide +kernel

theorem whole0502 : fitRange 5 0 2 c0502 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0502at0 verify0502at16) (fit_append (x:=16) (y:=16) verify0502at32 verify0502at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0502at64 verify0502at80) (fit_append (x:=16) (y:=16) verify0502at96 verify0502at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0502at128 verify0502at144) (fit_append (x:=16) (y:=16) verify0502at160 verify0502at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0502at192 verify0502at208) (fit_append (x:=16) (y:=16) verify0502at224 verify0502at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0502at256 verify0502at272) verify0502at288))
theorem count0502 : c0502.length = 296 := by decide +kernel

theorem fitted0502 : Fitted 5 0 2 EdenSix.c0502 := by
  have h : central 5 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 5 0 2 h) safe0502 whole0502 count0502 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0502
#print axioms EdenTri.Raw.fitted0502
