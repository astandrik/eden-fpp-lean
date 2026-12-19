import TriRawFitBridge
import TriRawVerified
import TriRawAt0821
import S6Raw0821

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0821at0 : fitRange 8 2 1 c0821 0 16 = true := by decide +kernel
theorem verify0821at16 : fitRange 8 2 1 c0821 16 16 = true := by decide +kernel
theorem verify0821at32 : fitRange 8 2 1 c0821 32 16 = true := by decide +kernel
theorem verify0821at48 : fitRange 8 2 1 c0821 48 16 = true := by decide +kernel
theorem verify0821at64 : fitRange 8 2 1 c0821 64 16 = true := by decide +kernel
theorem verify0821at80 : fitRange 8 2 1 c0821 80 16 = true := by decide +kernel
theorem verify0821at96 : fitRange 8 2 1 c0821 96 16 = true := by decide +kernel
theorem verify0821at112 : fitRange 8 2 1 c0821 112 16 = true := by decide +kernel
theorem verify0821at128 : fitRange 8 2 1 c0821 128 16 = true := by decide +kernel
theorem verify0821at144 : fitRange 8 2 1 c0821 144 16 = true := by decide +kernel
theorem verify0821at160 : fitRange 8 2 1 c0821 160 16 = true := by decide +kernel
theorem verify0821at176 : fitRange 8 2 1 c0821 176 16 = true := by decide +kernel
theorem verify0821at192 : fitRange 8 2 1 c0821 192 16 = true := by decide +kernel
theorem verify0821at208 : fitRange 8 2 1 c0821 208 16 = true := by decide +kernel
theorem verify0821at224 : fitRange 8 2 1 c0821 224 16 = true := by decide +kernel
theorem verify0821at240 : fitRange 8 2 1 c0821 240 16 = true := by decide +kernel
theorem verify0821at256 : fitRange 8 2 1 c0821 256 16 = true := by decide +kernel
theorem verify0821at272 : fitRange 8 2 1 c0821 272 16 = true := by decide +kernel
theorem verify0821at288 : fitRange 8 2 1 c0821 288 16 = true := by decide +kernel
theorem verify0821at304 : fitRange 8 2 1 c0821 304 4 = true := by decide +kernel

theorem whole0821 : fitRange 8 2 1 c0821 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0821at0 verify0821at16) (fit_append (x:=16) (y:=16) verify0821at32 verify0821at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0821at64 verify0821at80) (fit_append (x:=16) (y:=16) verify0821at96 verify0821at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0821at128 verify0821at144) (fit_append (x:=16) (y:=16) verify0821at160 verify0821at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0821at192 verify0821at208) (fit_append (x:=16) (y:=16) verify0821at224 verify0821at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0821at256 verify0821at272) (fit_append (x:=16) (y:=4) verify0821at288 verify0821at304)))
theorem count0821 : c0821.length = 308 := by decide +kernel

theorem fitted0821 : Fitted 8 2 1 EdenSix.c0821 := by
  have h : central 8 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 8 2 1 h) safe0821 whole0821 count0821 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0821
#print axioms EdenTri.Raw.fitted0821
