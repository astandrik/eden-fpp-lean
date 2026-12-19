import TriRawFitBridge
import TriRawVerified
import TriRawAt1110
import S6Raw1110

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1110at0 : fitRange 11 1 0 c1110 0 16 = true := by decide +kernel
theorem verify1110at16 : fitRange 11 1 0 c1110 16 16 = true := by decide +kernel
theorem verify1110at32 : fitRange 11 1 0 c1110 32 16 = true := by decide +kernel
theorem verify1110at48 : fitRange 11 1 0 c1110 48 16 = true := by decide +kernel
theorem verify1110at64 : fitRange 11 1 0 c1110 64 16 = true := by decide +kernel
theorem verify1110at80 : fitRange 11 1 0 c1110 80 16 = true := by decide +kernel
theorem verify1110at96 : fitRange 11 1 0 c1110 96 16 = true := by decide +kernel
theorem verify1110at112 : fitRange 11 1 0 c1110 112 16 = true := by decide +kernel
theorem verify1110at128 : fitRange 11 1 0 c1110 128 16 = true := by decide +kernel
theorem verify1110at144 : fitRange 11 1 0 c1110 144 16 = true := by decide +kernel
theorem verify1110at160 : fitRange 11 1 0 c1110 160 16 = true := by decide +kernel
theorem verify1110at176 : fitRange 11 1 0 c1110 176 16 = true := by decide +kernel
theorem verify1110at192 : fitRange 11 1 0 c1110 192 16 = true := by decide +kernel
theorem verify1110at208 : fitRange 11 1 0 c1110 208 16 = true := by decide +kernel
theorem verify1110at224 : fitRange 11 1 0 c1110 224 16 = true := by decide +kernel
theorem verify1110at240 : fitRange 11 1 0 c1110 240 16 = true := by decide +kernel
theorem verify1110at256 : fitRange 11 1 0 c1110 256 16 = true := by decide +kernel
theorem verify1110at272 : fitRange 11 1 0 c1110 272 16 = true := by decide +kernel
theorem verify1110at288 : fitRange 11 1 0 c1110 288 16 = true := by decide +kernel
theorem verify1110at304 : fitRange 11 1 0 c1110 304 16 = true := by decide +kernel

theorem whole1110 : fitRange 11 1 0 c1110 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1110at0 verify1110at16) (fit_append (x:=16) (y:=16) verify1110at32 verify1110at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1110at64 verify1110at80) (fit_append (x:=16) (y:=16) verify1110at96 verify1110at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1110at128 verify1110at144) (fit_append (x:=16) (y:=16) verify1110at160 verify1110at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1110at192 verify1110at208) (fit_append (x:=16) (y:=16) verify1110at224 verify1110at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1110at256 verify1110at272) (fit_append (x:=16) (y:=16) verify1110at288 verify1110at304)))
theorem count1110 : c1110.length = 320 := by decide +kernel

theorem fitted1110 : Fitted 11 1 0 EdenSix.c1110 := by
  have h : central 11 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 11 1 0 h) safe1110 whole1110 count1110 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1110
#print axioms EdenTri.Raw.fitted1110
