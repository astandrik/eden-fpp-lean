import TriRawFitBridge
import TriRawVerified
import TriRawAt1021
import S6Raw1021

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1021at0 : fitRange 10 2 1 c1021 0 16 = true := by decide +kernel
theorem verify1021at16 : fitRange 10 2 1 c1021 16 16 = true := by decide +kernel
theorem verify1021at32 : fitRange 10 2 1 c1021 32 16 = true := by decide +kernel
theorem verify1021at48 : fitRange 10 2 1 c1021 48 16 = true := by decide +kernel
theorem verify1021at64 : fitRange 10 2 1 c1021 64 16 = true := by decide +kernel
theorem verify1021at80 : fitRange 10 2 1 c1021 80 16 = true := by decide +kernel
theorem verify1021at96 : fitRange 10 2 1 c1021 96 16 = true := by decide +kernel
theorem verify1021at112 : fitRange 10 2 1 c1021 112 16 = true := by decide +kernel
theorem verify1021at128 : fitRange 10 2 1 c1021 128 16 = true := by decide +kernel
theorem verify1021at144 : fitRange 10 2 1 c1021 144 16 = true := by decide +kernel
theorem verify1021at160 : fitRange 10 2 1 c1021 160 16 = true := by decide +kernel
theorem verify1021at176 : fitRange 10 2 1 c1021 176 16 = true := by decide +kernel
theorem verify1021at192 : fitRange 10 2 1 c1021 192 16 = true := by decide +kernel
theorem verify1021at208 : fitRange 10 2 1 c1021 208 16 = true := by decide +kernel
theorem verify1021at224 : fitRange 10 2 1 c1021 224 16 = true := by decide +kernel
theorem verify1021at240 : fitRange 10 2 1 c1021 240 16 = true := by decide +kernel
theorem verify1021at256 : fitRange 10 2 1 c1021 256 16 = true := by decide +kernel
theorem verify1021at272 : fitRange 10 2 1 c1021 272 16 = true := by decide +kernel
theorem verify1021at288 : fitRange 10 2 1 c1021 288 16 = true := by decide +kernel
theorem verify1021at304 : fitRange 10 2 1 c1021 304 12 = true := by decide +kernel

theorem whole1021 : fitRange 10 2 1 c1021 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1021at0 verify1021at16) (fit_append (x:=16) (y:=16) verify1021at32 verify1021at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1021at64 verify1021at80) (fit_append (x:=16) (y:=16) verify1021at96 verify1021at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1021at128 verify1021at144) (fit_append (x:=16) (y:=16) verify1021at160 verify1021at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1021at192 verify1021at208) (fit_append (x:=16) (y:=16) verify1021at224 verify1021at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1021at256 verify1021at272) (fit_append (x:=16) (y:=12) verify1021at288 verify1021at304)))
theorem count1021 : c1021.length = 316 := by decide +kernel

theorem fitted1021 : Fitted 10 2 1 EdenSix.c1021 := by
  have h : central 10 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 10 2 1 h) safe1021 whole1021 count1021 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1021
#print axioms EdenTri.Raw.fitted1021
