import TriRawFitBridge
import TriRawVerified
import TriRawAt1412
import S6Raw1412

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1412at0 : fitRange 14 1 2 c1412 0 16 = true := by decide +kernel
theorem verify1412at16 : fitRange 14 1 2 c1412 16 16 = true := by decide +kernel
theorem verify1412at32 : fitRange 14 1 2 c1412 32 16 = true := by decide +kernel
theorem verify1412at48 : fitRange 14 1 2 c1412 48 16 = true := by decide +kernel
theorem verify1412at64 : fitRange 14 1 2 c1412 64 16 = true := by decide +kernel
theorem verify1412at80 : fitRange 14 1 2 c1412 80 16 = true := by decide +kernel
theorem verify1412at96 : fitRange 14 1 2 c1412 96 16 = true := by decide +kernel
theorem verify1412at112 : fitRange 14 1 2 c1412 112 16 = true := by decide +kernel
theorem verify1412at128 : fitRange 14 1 2 c1412 128 16 = true := by decide +kernel
theorem verify1412at144 : fitRange 14 1 2 c1412 144 16 = true := by decide +kernel
theorem verify1412at160 : fitRange 14 1 2 c1412 160 16 = true := by decide +kernel
theorem verify1412at176 : fitRange 14 1 2 c1412 176 16 = true := by decide +kernel
theorem verify1412at192 : fitRange 14 1 2 c1412 192 16 = true := by decide +kernel
theorem verify1412at208 : fitRange 14 1 2 c1412 208 16 = true := by decide +kernel
theorem verify1412at224 : fitRange 14 1 2 c1412 224 16 = true := by decide +kernel
theorem verify1412at240 : fitRange 14 1 2 c1412 240 16 = true := by decide +kernel
theorem verify1412at256 : fitRange 14 1 2 c1412 256 16 = true := by decide +kernel
theorem verify1412at272 : fitRange 14 1 2 c1412 272 16 = true := by decide +kernel
theorem verify1412at288 : fitRange 14 1 2 c1412 288 16 = true := by decide +kernel
theorem verify1412at304 : fitRange 14 1 2 c1412 304 16 = true := by decide +kernel
theorem verify1412at320 : fitRange 14 1 2 c1412 320 12 = true := by decide +kernel

theorem whole1412 : fitRange 14 1 2 c1412 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1412at0 verify1412at16) (fit_append (x:=16) (y:=16) verify1412at32 verify1412at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1412at64 verify1412at80) (fit_append (x:=16) (y:=16) verify1412at96 verify1412at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1412at128 verify1412at144) (fit_append (x:=16) (y:=16) verify1412at160 verify1412at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1412at192 verify1412at208) (fit_append (x:=16) (y:=16) verify1412at224 verify1412at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1412at256 verify1412at272) (fit_append (x:=16) (y:=16) verify1412at288 verify1412at304)) verify1412at320))
theorem count1412 : c1412.length = 332 := by decide +kernel

theorem fitted1412 : Fitted 14 1 2 EdenSix.c1412 := by
  have h : central 14 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 14 1 2 h) safe1412 whole1412 count1412 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1412
#print axioms EdenTri.Raw.fitted1412
