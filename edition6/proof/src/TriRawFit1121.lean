import TriRawFitBridge
import TriRawVerified
import TriRawAt1121
import S6Raw1121

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1121at0 : fitRange 11 2 1 c1121 0 16 = true := by decide +kernel
theorem verify1121at16 : fitRange 11 2 1 c1121 16 16 = true := by decide +kernel
theorem verify1121at32 : fitRange 11 2 1 c1121 32 16 = true := by decide +kernel
theorem verify1121at48 : fitRange 11 2 1 c1121 48 16 = true := by decide +kernel
theorem verify1121at64 : fitRange 11 2 1 c1121 64 16 = true := by decide +kernel
theorem verify1121at80 : fitRange 11 2 1 c1121 80 16 = true := by decide +kernel
theorem verify1121at96 : fitRange 11 2 1 c1121 96 16 = true := by decide +kernel
theorem verify1121at112 : fitRange 11 2 1 c1121 112 16 = true := by decide +kernel
theorem verify1121at128 : fitRange 11 2 1 c1121 128 16 = true := by decide +kernel
theorem verify1121at144 : fitRange 11 2 1 c1121 144 16 = true := by decide +kernel
theorem verify1121at160 : fitRange 11 2 1 c1121 160 16 = true := by decide +kernel
theorem verify1121at176 : fitRange 11 2 1 c1121 176 16 = true := by decide +kernel
theorem verify1121at192 : fitRange 11 2 1 c1121 192 16 = true := by decide +kernel
theorem verify1121at208 : fitRange 11 2 1 c1121 208 16 = true := by decide +kernel
theorem verify1121at224 : fitRange 11 2 1 c1121 224 16 = true := by decide +kernel
theorem verify1121at240 : fitRange 11 2 1 c1121 240 16 = true := by decide +kernel
theorem verify1121at256 : fitRange 11 2 1 c1121 256 16 = true := by decide +kernel
theorem verify1121at272 : fitRange 11 2 1 c1121 272 16 = true := by decide +kernel
theorem verify1121at288 : fitRange 11 2 1 c1121 288 16 = true := by decide +kernel
theorem verify1121at304 : fitRange 11 2 1 c1121 304 16 = true := by decide +kernel

theorem whole1121 : fitRange 11 2 1 c1121 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1121at0 verify1121at16) (fit_append (x:=16) (y:=16) verify1121at32 verify1121at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1121at64 verify1121at80) (fit_append (x:=16) (y:=16) verify1121at96 verify1121at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1121at128 verify1121at144) (fit_append (x:=16) (y:=16) verify1121at160 verify1121at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1121at192 verify1121at208) (fit_append (x:=16) (y:=16) verify1121at224 verify1121at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1121at256 verify1121at272) (fit_append (x:=16) (y:=16) verify1121at288 verify1121at304)))
theorem count1121 : c1121.length = 320 := by decide +kernel

theorem fitted1121 : Fitted 11 2 1 EdenSix.c1121 := by
  have h : central 11 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 11 2 1 h) safe1121 whole1121 count1121 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1121
#print axioms EdenTri.Raw.fitted1121
