import TriRawFitBridge
import TriRawVerified
import TriRawAt1120
import S6Raw1120

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1120at0 : fitRange 11 2 0 c1120 0 16 = true := by decide +kernel
theorem verify1120at16 : fitRange 11 2 0 c1120 16 16 = true := by decide +kernel
theorem verify1120at32 : fitRange 11 2 0 c1120 32 16 = true := by decide +kernel
theorem verify1120at48 : fitRange 11 2 0 c1120 48 16 = true := by decide +kernel
theorem verify1120at64 : fitRange 11 2 0 c1120 64 16 = true := by decide +kernel
theorem verify1120at80 : fitRange 11 2 0 c1120 80 16 = true := by decide +kernel
theorem verify1120at96 : fitRange 11 2 0 c1120 96 16 = true := by decide +kernel
theorem verify1120at112 : fitRange 11 2 0 c1120 112 16 = true := by decide +kernel
theorem verify1120at128 : fitRange 11 2 0 c1120 128 16 = true := by decide +kernel
theorem verify1120at144 : fitRange 11 2 0 c1120 144 16 = true := by decide +kernel
theorem verify1120at160 : fitRange 11 2 0 c1120 160 16 = true := by decide +kernel
theorem verify1120at176 : fitRange 11 2 0 c1120 176 16 = true := by decide +kernel
theorem verify1120at192 : fitRange 11 2 0 c1120 192 16 = true := by decide +kernel
theorem verify1120at208 : fitRange 11 2 0 c1120 208 16 = true := by decide +kernel
theorem verify1120at224 : fitRange 11 2 0 c1120 224 16 = true := by decide +kernel
theorem verify1120at240 : fitRange 11 2 0 c1120 240 16 = true := by decide +kernel
theorem verify1120at256 : fitRange 11 2 0 c1120 256 16 = true := by decide +kernel
theorem verify1120at272 : fitRange 11 2 0 c1120 272 16 = true := by decide +kernel
theorem verify1120at288 : fitRange 11 2 0 c1120 288 16 = true := by decide +kernel
theorem verify1120at304 : fitRange 11 2 0 c1120 304 16 = true := by decide +kernel

theorem whole1120 : fitRange 11 2 0 c1120 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1120at0 verify1120at16) (fit_append (x:=16) (y:=16) verify1120at32 verify1120at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1120at64 verify1120at80) (fit_append (x:=16) (y:=16) verify1120at96 verify1120at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1120at128 verify1120at144) (fit_append (x:=16) (y:=16) verify1120at160 verify1120at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1120at192 verify1120at208) (fit_append (x:=16) (y:=16) verify1120at224 verify1120at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1120at256 verify1120at272) (fit_append (x:=16) (y:=16) verify1120at288 verify1120at304)))
theorem count1120 : c1120.length = 320 := by decide +kernel

theorem fitted1120 : Fitted 11 2 0 EdenSix.c1120 := by
  have h : central 11 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 11 2 0 h) safe1120 whole1120 count1120 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1120
#print axioms EdenTri.Raw.fitted1120
