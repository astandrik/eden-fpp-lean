import TriRawFitBridge
import TriRawVerified
import TriRawAt0912
import S6Raw0912

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0912at0 : fitRange 9 1 2 c0912 0 16 = true := by decide +kernel
theorem verify0912at16 : fitRange 9 1 2 c0912 16 16 = true := by decide +kernel
theorem verify0912at32 : fitRange 9 1 2 c0912 32 16 = true := by decide +kernel
theorem verify0912at48 : fitRange 9 1 2 c0912 48 16 = true := by decide +kernel
theorem verify0912at64 : fitRange 9 1 2 c0912 64 16 = true := by decide +kernel
theorem verify0912at80 : fitRange 9 1 2 c0912 80 16 = true := by decide +kernel
theorem verify0912at96 : fitRange 9 1 2 c0912 96 16 = true := by decide +kernel
theorem verify0912at112 : fitRange 9 1 2 c0912 112 16 = true := by decide +kernel
theorem verify0912at128 : fitRange 9 1 2 c0912 128 16 = true := by decide +kernel
theorem verify0912at144 : fitRange 9 1 2 c0912 144 16 = true := by decide +kernel
theorem verify0912at160 : fitRange 9 1 2 c0912 160 16 = true := by decide +kernel
theorem verify0912at176 : fitRange 9 1 2 c0912 176 16 = true := by decide +kernel
theorem verify0912at192 : fitRange 9 1 2 c0912 192 16 = true := by decide +kernel
theorem verify0912at208 : fitRange 9 1 2 c0912 208 16 = true := by decide +kernel
theorem verify0912at224 : fitRange 9 1 2 c0912 224 16 = true := by decide +kernel
theorem verify0912at240 : fitRange 9 1 2 c0912 240 16 = true := by decide +kernel
theorem verify0912at256 : fitRange 9 1 2 c0912 256 16 = true := by decide +kernel
theorem verify0912at272 : fitRange 9 1 2 c0912 272 16 = true := by decide +kernel
theorem verify0912at288 : fitRange 9 1 2 c0912 288 16 = true := by decide +kernel
theorem verify0912at304 : fitRange 9 1 2 c0912 304 8 = true := by decide +kernel

theorem whole0912 : fitRange 9 1 2 c0912 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0912at0 verify0912at16) (fit_append (x:=16) (y:=16) verify0912at32 verify0912at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0912at64 verify0912at80) (fit_append (x:=16) (y:=16) verify0912at96 verify0912at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0912at128 verify0912at144) (fit_append (x:=16) (y:=16) verify0912at160 verify0912at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0912at192 verify0912at208) (fit_append (x:=16) (y:=16) verify0912at224 verify0912at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0912at256 verify0912at272) (fit_append (x:=16) (y:=8) verify0912at288 verify0912at304)))
theorem count0912 : c0912.length = 312 := by decide +kernel

theorem fitted0912 : Fitted 9 1 2 EdenSix.c0912 := by
  have h : central 9 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 9 1 2 h) safe0912 whole0912 count0912 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0912
#print axioms EdenTri.Raw.fitted0912
