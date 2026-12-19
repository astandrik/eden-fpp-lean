import TriRawFitBridge
import TriRawVerified
import TriRawAt1010
import S6Raw1010

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1010at0 : fitRange 10 1 0 c1010 0 16 = true := by decide +kernel
theorem verify1010at16 : fitRange 10 1 0 c1010 16 16 = true := by decide +kernel
theorem verify1010at32 : fitRange 10 1 0 c1010 32 16 = true := by decide +kernel
theorem verify1010at48 : fitRange 10 1 0 c1010 48 16 = true := by decide +kernel
theorem verify1010at64 : fitRange 10 1 0 c1010 64 16 = true := by decide +kernel
theorem verify1010at80 : fitRange 10 1 0 c1010 80 16 = true := by decide +kernel
theorem verify1010at96 : fitRange 10 1 0 c1010 96 16 = true := by decide +kernel
theorem verify1010at112 : fitRange 10 1 0 c1010 112 16 = true := by decide +kernel
theorem verify1010at128 : fitRange 10 1 0 c1010 128 16 = true := by decide +kernel
theorem verify1010at144 : fitRange 10 1 0 c1010 144 16 = true := by decide +kernel
theorem verify1010at160 : fitRange 10 1 0 c1010 160 16 = true := by decide +kernel
theorem verify1010at176 : fitRange 10 1 0 c1010 176 16 = true := by decide +kernel
theorem verify1010at192 : fitRange 10 1 0 c1010 192 16 = true := by decide +kernel
theorem verify1010at208 : fitRange 10 1 0 c1010 208 16 = true := by decide +kernel
theorem verify1010at224 : fitRange 10 1 0 c1010 224 16 = true := by decide +kernel
theorem verify1010at240 : fitRange 10 1 0 c1010 240 16 = true := by decide +kernel
theorem verify1010at256 : fitRange 10 1 0 c1010 256 16 = true := by decide +kernel
theorem verify1010at272 : fitRange 10 1 0 c1010 272 16 = true := by decide +kernel
theorem verify1010at288 : fitRange 10 1 0 c1010 288 16 = true := by decide +kernel
theorem verify1010at304 : fitRange 10 1 0 c1010 304 12 = true := by decide +kernel

theorem whole1010 : fitRange 10 1 0 c1010 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1010at0 verify1010at16) (fit_append (x:=16) (y:=16) verify1010at32 verify1010at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1010at64 verify1010at80) (fit_append (x:=16) (y:=16) verify1010at96 verify1010at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1010at128 verify1010at144) (fit_append (x:=16) (y:=16) verify1010at160 verify1010at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1010at192 verify1010at208) (fit_append (x:=16) (y:=16) verify1010at224 verify1010at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1010at256 verify1010at272) (fit_append (x:=16) (y:=12) verify1010at288 verify1010at304)))
theorem count1010 : c1010.length = 316 := by decide +kernel

theorem fitted1010 : Fitted 10 1 0 EdenSix.c1010 := by
  have h : central 10 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 10 1 0 h) safe1010 whole1010 count1010 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1010
#print axioms EdenTri.Raw.fitted1010
