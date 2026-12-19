import TriRawFitBridge
import TriRawVerified
import TriRawAt0411
import S6Raw0411

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0411at0 : fitRange 4 1 1 c0411 0 16 = true := by decide +kernel
theorem verify0411at16 : fitRange 4 1 1 c0411 16 16 = true := by decide +kernel
theorem verify0411at32 : fitRange 4 1 1 c0411 32 16 = true := by decide +kernel
theorem verify0411at48 : fitRange 4 1 1 c0411 48 16 = true := by decide +kernel
theorem verify0411at64 : fitRange 4 1 1 c0411 64 16 = true := by decide +kernel
theorem verify0411at80 : fitRange 4 1 1 c0411 80 16 = true := by decide +kernel
theorem verify0411at96 : fitRange 4 1 1 c0411 96 16 = true := by decide +kernel
theorem verify0411at112 : fitRange 4 1 1 c0411 112 16 = true := by decide +kernel
theorem verify0411at128 : fitRange 4 1 1 c0411 128 16 = true := by decide +kernel
theorem verify0411at144 : fitRange 4 1 1 c0411 144 16 = true := by decide +kernel
theorem verify0411at160 : fitRange 4 1 1 c0411 160 16 = true := by decide +kernel
theorem verify0411at176 : fitRange 4 1 1 c0411 176 16 = true := by decide +kernel
theorem verify0411at192 : fitRange 4 1 1 c0411 192 16 = true := by decide +kernel
theorem verify0411at208 : fitRange 4 1 1 c0411 208 16 = true := by decide +kernel
theorem verify0411at224 : fitRange 4 1 1 c0411 224 16 = true := by decide +kernel
theorem verify0411at240 : fitRange 4 1 1 c0411 240 16 = true := by decide +kernel
theorem verify0411at256 : fitRange 4 1 1 c0411 256 16 = true := by decide +kernel
theorem verify0411at272 : fitRange 4 1 1 c0411 272 16 = true := by decide +kernel
theorem verify0411at288 : fitRange 4 1 1 c0411 288 4 = true := by decide +kernel

theorem whole0411 : fitRange 4 1 1 c0411 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0411at0 verify0411at16) (fit_append (x:=16) (y:=16) verify0411at32 verify0411at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0411at64 verify0411at80) (fit_append (x:=16) (y:=16) verify0411at96 verify0411at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0411at128 verify0411at144) (fit_append (x:=16) (y:=16) verify0411at160 verify0411at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0411at192 verify0411at208) (fit_append (x:=16) (y:=16) verify0411at224 verify0411at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0411at256 verify0411at272) verify0411at288))
theorem count0411 : c0411.length = 292 := by decide +kernel

theorem fitted0411 : Fitted 4 1 1 EdenSix.c0411 := by
  have h : central 4 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 4 1 1 h) safe0411 whole0411 count0411 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0411
#print axioms EdenTri.Raw.fitted0411
