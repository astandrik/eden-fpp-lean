import TriRawFitBridge
import TriRawVerified
import TriRawAt1101
import S6Raw1101

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1101at0 : fitRange 11 0 1 c1101 0 16 = true := by decide +kernel
theorem verify1101at16 : fitRange 11 0 1 c1101 16 16 = true := by decide +kernel
theorem verify1101at32 : fitRange 11 0 1 c1101 32 16 = true := by decide +kernel
theorem verify1101at48 : fitRange 11 0 1 c1101 48 16 = true := by decide +kernel
theorem verify1101at64 : fitRange 11 0 1 c1101 64 16 = true := by decide +kernel
theorem verify1101at80 : fitRange 11 0 1 c1101 80 16 = true := by decide +kernel
theorem verify1101at96 : fitRange 11 0 1 c1101 96 16 = true := by decide +kernel
theorem verify1101at112 : fitRange 11 0 1 c1101 112 16 = true := by decide +kernel
theorem verify1101at128 : fitRange 11 0 1 c1101 128 16 = true := by decide +kernel
theorem verify1101at144 : fitRange 11 0 1 c1101 144 16 = true := by decide +kernel
theorem verify1101at160 : fitRange 11 0 1 c1101 160 16 = true := by decide +kernel
theorem verify1101at176 : fitRange 11 0 1 c1101 176 16 = true := by decide +kernel
theorem verify1101at192 : fitRange 11 0 1 c1101 192 16 = true := by decide +kernel
theorem verify1101at208 : fitRange 11 0 1 c1101 208 16 = true := by decide +kernel
theorem verify1101at224 : fitRange 11 0 1 c1101 224 16 = true := by decide +kernel
theorem verify1101at240 : fitRange 11 0 1 c1101 240 16 = true := by decide +kernel
theorem verify1101at256 : fitRange 11 0 1 c1101 256 16 = true := by decide +kernel
theorem verify1101at272 : fitRange 11 0 1 c1101 272 16 = true := by decide +kernel
theorem verify1101at288 : fitRange 11 0 1 c1101 288 16 = true := by decide +kernel
theorem verify1101at304 : fitRange 11 0 1 c1101 304 16 = true := by decide +kernel

theorem whole1101 : fitRange 11 0 1 c1101 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1101at0 verify1101at16) (fit_append (x:=16) (y:=16) verify1101at32 verify1101at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1101at64 verify1101at80) (fit_append (x:=16) (y:=16) verify1101at96 verify1101at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1101at128 verify1101at144) (fit_append (x:=16) (y:=16) verify1101at160 verify1101at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1101at192 verify1101at208) (fit_append (x:=16) (y:=16) verify1101at224 verify1101at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1101at256 verify1101at272) (fit_append (x:=16) (y:=16) verify1101at288 verify1101at304)))
theorem count1101 : c1101.length = 320 := by decide +kernel

theorem fitted1101 : Fitted 11 0 1 EdenSix.c1101 := by
  have h : central 11 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 11 0 1 h) safe1101 whole1101 count1101 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1101
#print axioms EdenTri.Raw.fitted1101
