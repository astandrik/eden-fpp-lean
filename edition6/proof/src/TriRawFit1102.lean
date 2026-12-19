import TriRawFitBridge
import TriRawVerified
import TriRawAt1102
import S6Raw1102

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1102at0 : fitRange 11 0 2 c1102 0 16 = true := by decide +kernel
theorem verify1102at16 : fitRange 11 0 2 c1102 16 16 = true := by decide +kernel
theorem verify1102at32 : fitRange 11 0 2 c1102 32 16 = true := by decide +kernel
theorem verify1102at48 : fitRange 11 0 2 c1102 48 16 = true := by decide +kernel
theorem verify1102at64 : fitRange 11 0 2 c1102 64 16 = true := by decide +kernel
theorem verify1102at80 : fitRange 11 0 2 c1102 80 16 = true := by decide +kernel
theorem verify1102at96 : fitRange 11 0 2 c1102 96 16 = true := by decide +kernel
theorem verify1102at112 : fitRange 11 0 2 c1102 112 16 = true := by decide +kernel
theorem verify1102at128 : fitRange 11 0 2 c1102 128 16 = true := by decide +kernel
theorem verify1102at144 : fitRange 11 0 2 c1102 144 16 = true := by decide +kernel
theorem verify1102at160 : fitRange 11 0 2 c1102 160 16 = true := by decide +kernel
theorem verify1102at176 : fitRange 11 0 2 c1102 176 16 = true := by decide +kernel
theorem verify1102at192 : fitRange 11 0 2 c1102 192 16 = true := by decide +kernel
theorem verify1102at208 : fitRange 11 0 2 c1102 208 16 = true := by decide +kernel
theorem verify1102at224 : fitRange 11 0 2 c1102 224 16 = true := by decide +kernel
theorem verify1102at240 : fitRange 11 0 2 c1102 240 16 = true := by decide +kernel
theorem verify1102at256 : fitRange 11 0 2 c1102 256 16 = true := by decide +kernel
theorem verify1102at272 : fitRange 11 0 2 c1102 272 16 = true := by decide +kernel
theorem verify1102at288 : fitRange 11 0 2 c1102 288 16 = true := by decide +kernel
theorem verify1102at304 : fitRange 11 0 2 c1102 304 16 = true := by decide +kernel

theorem whole1102 : fitRange 11 0 2 c1102 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1102at0 verify1102at16) (fit_append (x:=16) (y:=16) verify1102at32 verify1102at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1102at64 verify1102at80) (fit_append (x:=16) (y:=16) verify1102at96 verify1102at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1102at128 verify1102at144) (fit_append (x:=16) (y:=16) verify1102at160 verify1102at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1102at192 verify1102at208) (fit_append (x:=16) (y:=16) verify1102at224 verify1102at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1102at256 verify1102at272) (fit_append (x:=16) (y:=16) verify1102at288 verify1102at304)))
theorem count1102 : c1102.length = 320 := by decide +kernel

theorem fitted1102 : Fitted 11 0 2 EdenSix.c1102 := by
  have h : central 11 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 11 0 2 h) safe1102 whole1102 count1102 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1102
#print axioms EdenTri.Raw.fitted1102
