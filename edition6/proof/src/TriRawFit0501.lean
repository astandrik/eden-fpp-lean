import TriRawFitBridge
import TriRawVerified
import TriRawAt0501
import S6Raw0501

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0501at0 : fitRange 5 0 1 c0501 0 16 = true := by decide +kernel
theorem verify0501at16 : fitRange 5 0 1 c0501 16 16 = true := by decide +kernel
theorem verify0501at32 : fitRange 5 0 1 c0501 32 16 = true := by decide +kernel
theorem verify0501at48 : fitRange 5 0 1 c0501 48 16 = true := by decide +kernel
theorem verify0501at64 : fitRange 5 0 1 c0501 64 16 = true := by decide +kernel
theorem verify0501at80 : fitRange 5 0 1 c0501 80 16 = true := by decide +kernel
theorem verify0501at96 : fitRange 5 0 1 c0501 96 16 = true := by decide +kernel
theorem verify0501at112 : fitRange 5 0 1 c0501 112 16 = true := by decide +kernel
theorem verify0501at128 : fitRange 5 0 1 c0501 128 16 = true := by decide +kernel
theorem verify0501at144 : fitRange 5 0 1 c0501 144 16 = true := by decide +kernel
theorem verify0501at160 : fitRange 5 0 1 c0501 160 16 = true := by decide +kernel
theorem verify0501at176 : fitRange 5 0 1 c0501 176 16 = true := by decide +kernel
theorem verify0501at192 : fitRange 5 0 1 c0501 192 16 = true := by decide +kernel
theorem verify0501at208 : fitRange 5 0 1 c0501 208 16 = true := by decide +kernel
theorem verify0501at224 : fitRange 5 0 1 c0501 224 16 = true := by decide +kernel
theorem verify0501at240 : fitRange 5 0 1 c0501 240 16 = true := by decide +kernel
theorem verify0501at256 : fitRange 5 0 1 c0501 256 16 = true := by decide +kernel
theorem verify0501at272 : fitRange 5 0 1 c0501 272 16 = true := by decide +kernel
theorem verify0501at288 : fitRange 5 0 1 c0501 288 8 = true := by decide +kernel

theorem whole0501 : fitRange 5 0 1 c0501 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0501at0 verify0501at16) (fit_append (x:=16) (y:=16) verify0501at32 verify0501at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0501at64 verify0501at80) (fit_append (x:=16) (y:=16) verify0501at96 verify0501at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0501at128 verify0501at144) (fit_append (x:=16) (y:=16) verify0501at160 verify0501at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0501at192 verify0501at208) (fit_append (x:=16) (y:=16) verify0501at224 verify0501at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0501at256 verify0501at272) verify0501at288))
theorem count0501 : c0501.length = 296 := by decide +kernel

theorem fitted0501 : Fitted 5 0 1 EdenSix.c0501 := by
  have h : central 5 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 5 0 1 h) safe0501 whole0501 count0501 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0501
#print axioms EdenTri.Raw.fitted0501
