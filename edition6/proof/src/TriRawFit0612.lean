import TriRawFitBridge
import TriRawVerified
import TriRawAt0612
import S6Raw0612

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0612at0 : fitRange 6 1 2 c0612 0 16 = true := by decide +kernel
theorem verify0612at16 : fitRange 6 1 2 c0612 16 16 = true := by decide +kernel
theorem verify0612at32 : fitRange 6 1 2 c0612 32 16 = true := by decide +kernel
theorem verify0612at48 : fitRange 6 1 2 c0612 48 16 = true := by decide +kernel
theorem verify0612at64 : fitRange 6 1 2 c0612 64 16 = true := by decide +kernel
theorem verify0612at80 : fitRange 6 1 2 c0612 80 16 = true := by decide +kernel
theorem verify0612at96 : fitRange 6 1 2 c0612 96 16 = true := by decide +kernel
theorem verify0612at112 : fitRange 6 1 2 c0612 112 16 = true := by decide +kernel
theorem verify0612at128 : fitRange 6 1 2 c0612 128 16 = true := by decide +kernel
theorem verify0612at144 : fitRange 6 1 2 c0612 144 16 = true := by decide +kernel
theorem verify0612at160 : fitRange 6 1 2 c0612 160 16 = true := by decide +kernel
theorem verify0612at176 : fitRange 6 1 2 c0612 176 16 = true := by decide +kernel
theorem verify0612at192 : fitRange 6 1 2 c0612 192 16 = true := by decide +kernel
theorem verify0612at208 : fitRange 6 1 2 c0612 208 16 = true := by decide +kernel
theorem verify0612at224 : fitRange 6 1 2 c0612 224 16 = true := by decide +kernel
theorem verify0612at240 : fitRange 6 1 2 c0612 240 16 = true := by decide +kernel
theorem verify0612at256 : fitRange 6 1 2 c0612 256 16 = true := by decide +kernel
theorem verify0612at272 : fitRange 6 1 2 c0612 272 16 = true := by decide +kernel
theorem verify0612at288 : fitRange 6 1 2 c0612 288 12 = true := by decide +kernel

theorem whole0612 : fitRange 6 1 2 c0612 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0612at0 verify0612at16) (fit_append (x:=16) (y:=16) verify0612at32 verify0612at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0612at64 verify0612at80) (fit_append (x:=16) (y:=16) verify0612at96 verify0612at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0612at128 verify0612at144) (fit_append (x:=16) (y:=16) verify0612at160 verify0612at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0612at192 verify0612at208) (fit_append (x:=16) (y:=16) verify0612at224 verify0612at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0612at256 verify0612at272) verify0612at288))
theorem count0612 : c0612.length = 300 := by decide +kernel

theorem fitted0612 : Fitted 6 1 2 EdenSix.c0612 := by
  have h : central 6 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 6 1 2 h) safe0612 whole0612 count0612 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0612
#print axioms EdenTri.Raw.fitted0612
