import TriRawFitBridge
import TriRawVerified
import TriRawAt0400
import S6Raw0400

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0400at0 : fitRange 4 0 0 c0400 0 16 = true := by decide +kernel
theorem verify0400at16 : fitRange 4 0 0 c0400 16 16 = true := by decide +kernel
theorem verify0400at32 : fitRange 4 0 0 c0400 32 16 = true := by decide +kernel
theorem verify0400at48 : fitRange 4 0 0 c0400 48 16 = true := by decide +kernel
theorem verify0400at64 : fitRange 4 0 0 c0400 64 16 = true := by decide +kernel
theorem verify0400at80 : fitRange 4 0 0 c0400 80 16 = true := by decide +kernel
theorem verify0400at96 : fitRange 4 0 0 c0400 96 16 = true := by decide +kernel
theorem verify0400at112 : fitRange 4 0 0 c0400 112 16 = true := by decide +kernel
theorem verify0400at128 : fitRange 4 0 0 c0400 128 16 = true := by decide +kernel
theorem verify0400at144 : fitRange 4 0 0 c0400 144 16 = true := by decide +kernel
theorem verify0400at160 : fitRange 4 0 0 c0400 160 16 = true := by decide +kernel
theorem verify0400at176 : fitRange 4 0 0 c0400 176 16 = true := by decide +kernel
theorem verify0400at192 : fitRange 4 0 0 c0400 192 16 = true := by decide +kernel
theorem verify0400at208 : fitRange 4 0 0 c0400 208 16 = true := by decide +kernel
theorem verify0400at224 : fitRange 4 0 0 c0400 224 16 = true := by decide +kernel
theorem verify0400at240 : fitRange 4 0 0 c0400 240 16 = true := by decide +kernel
theorem verify0400at256 : fitRange 4 0 0 c0400 256 16 = true := by decide +kernel
theorem verify0400at272 : fitRange 4 0 0 c0400 272 16 = true := by decide +kernel
theorem verify0400at288 : fitRange 4 0 0 c0400 288 4 = true := by decide +kernel

theorem whole0400 : fitRange 4 0 0 c0400 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0400at0 verify0400at16) (fit_append (x:=16) (y:=16) verify0400at32 verify0400at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0400at64 verify0400at80) (fit_append (x:=16) (y:=16) verify0400at96 verify0400at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0400at128 verify0400at144) (fit_append (x:=16) (y:=16) verify0400at160 verify0400at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0400at192 verify0400at208) (fit_append (x:=16) (y:=16) verify0400at224 verify0400at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0400at256 verify0400at272) verify0400at288))
theorem count0400 : c0400.length = 292 := by decide +kernel

theorem fitted0400 : Fitted 4 0 0 EdenSix.c0400 := by
  have h : central 4 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 4 0 0 h) safe0400 whole0400 count0400 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0400
#print axioms EdenTri.Raw.fitted0400
