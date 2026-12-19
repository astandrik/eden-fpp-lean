import TriRawFitBridge
import TriRawVerified
import TriRawAt0512
import S6Raw0512

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0512at0 : fitRange 5 1 2 c0512 0 16 = true := by decide +kernel
theorem verify0512at16 : fitRange 5 1 2 c0512 16 16 = true := by decide +kernel
theorem verify0512at32 : fitRange 5 1 2 c0512 32 16 = true := by decide +kernel
theorem verify0512at48 : fitRange 5 1 2 c0512 48 16 = true := by decide +kernel
theorem verify0512at64 : fitRange 5 1 2 c0512 64 16 = true := by decide +kernel
theorem verify0512at80 : fitRange 5 1 2 c0512 80 16 = true := by decide +kernel
theorem verify0512at96 : fitRange 5 1 2 c0512 96 16 = true := by decide +kernel
theorem verify0512at112 : fitRange 5 1 2 c0512 112 16 = true := by decide +kernel
theorem verify0512at128 : fitRange 5 1 2 c0512 128 16 = true := by decide +kernel
theorem verify0512at144 : fitRange 5 1 2 c0512 144 16 = true := by decide +kernel
theorem verify0512at160 : fitRange 5 1 2 c0512 160 16 = true := by decide +kernel
theorem verify0512at176 : fitRange 5 1 2 c0512 176 16 = true := by decide +kernel
theorem verify0512at192 : fitRange 5 1 2 c0512 192 16 = true := by decide +kernel
theorem verify0512at208 : fitRange 5 1 2 c0512 208 16 = true := by decide +kernel
theorem verify0512at224 : fitRange 5 1 2 c0512 224 16 = true := by decide +kernel
theorem verify0512at240 : fitRange 5 1 2 c0512 240 16 = true := by decide +kernel
theorem verify0512at256 : fitRange 5 1 2 c0512 256 16 = true := by decide +kernel
theorem verify0512at272 : fitRange 5 1 2 c0512 272 16 = true := by decide +kernel
theorem verify0512at288 : fitRange 5 1 2 c0512 288 8 = true := by decide +kernel

theorem whole0512 : fitRange 5 1 2 c0512 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0512at0 verify0512at16) (fit_append (x:=16) (y:=16) verify0512at32 verify0512at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0512at64 verify0512at80) (fit_append (x:=16) (y:=16) verify0512at96 verify0512at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0512at128 verify0512at144) (fit_append (x:=16) (y:=16) verify0512at160 verify0512at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0512at192 verify0512at208) (fit_append (x:=16) (y:=16) verify0512at224 verify0512at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0512at256 verify0512at272) verify0512at288))
theorem count0512 : c0512.length = 296 := by decide +kernel

theorem fitted0512 : Fitted 5 1 2 EdenSix.c0512 := by
  have h : central 5 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 5 1 2 h) safe0512 whole0512 count0512 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0512
#print axioms EdenTri.Raw.fitted0512
