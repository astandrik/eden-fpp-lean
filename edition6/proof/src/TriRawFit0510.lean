import TriRawFitBridge
import TriRawVerified
import TriRawAt0510
import S6Raw0510

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0510at0 : fitRange 5 1 0 c0510 0 16 = true := by decide +kernel
theorem verify0510at16 : fitRange 5 1 0 c0510 16 16 = true := by decide +kernel
theorem verify0510at32 : fitRange 5 1 0 c0510 32 16 = true := by decide +kernel
theorem verify0510at48 : fitRange 5 1 0 c0510 48 16 = true := by decide +kernel
theorem verify0510at64 : fitRange 5 1 0 c0510 64 16 = true := by decide +kernel
theorem verify0510at80 : fitRange 5 1 0 c0510 80 16 = true := by decide +kernel
theorem verify0510at96 : fitRange 5 1 0 c0510 96 16 = true := by decide +kernel
theorem verify0510at112 : fitRange 5 1 0 c0510 112 16 = true := by decide +kernel
theorem verify0510at128 : fitRange 5 1 0 c0510 128 16 = true := by decide +kernel
theorem verify0510at144 : fitRange 5 1 0 c0510 144 16 = true := by decide +kernel
theorem verify0510at160 : fitRange 5 1 0 c0510 160 16 = true := by decide +kernel
theorem verify0510at176 : fitRange 5 1 0 c0510 176 16 = true := by decide +kernel
theorem verify0510at192 : fitRange 5 1 0 c0510 192 16 = true := by decide +kernel
theorem verify0510at208 : fitRange 5 1 0 c0510 208 16 = true := by decide +kernel
theorem verify0510at224 : fitRange 5 1 0 c0510 224 16 = true := by decide +kernel
theorem verify0510at240 : fitRange 5 1 0 c0510 240 16 = true := by decide +kernel
theorem verify0510at256 : fitRange 5 1 0 c0510 256 16 = true := by decide +kernel
theorem verify0510at272 : fitRange 5 1 0 c0510 272 16 = true := by decide +kernel
theorem verify0510at288 : fitRange 5 1 0 c0510 288 8 = true := by decide +kernel

theorem whole0510 : fitRange 5 1 0 c0510 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0510at0 verify0510at16) (fit_append (x:=16) (y:=16) verify0510at32 verify0510at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0510at64 verify0510at80) (fit_append (x:=16) (y:=16) verify0510at96 verify0510at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0510at128 verify0510at144) (fit_append (x:=16) (y:=16) verify0510at160 verify0510at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0510at192 verify0510at208) (fit_append (x:=16) (y:=16) verify0510at224 verify0510at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0510at256 verify0510at272) verify0510at288))
theorem count0510 : c0510.length = 296 := by decide +kernel

theorem fitted0510 : Fitted 5 1 0 EdenSix.c0510 := by
  have h : central 5 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 5 1 0 h) safe0510 whole0510 count0510 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0510
#print axioms EdenTri.Raw.fitted0510
