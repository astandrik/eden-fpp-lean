import TriRawFitBridge
import TriRawVerified
import TriRawAt1320
import S6Raw1320

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1320at0 : fitRange 13 2 0 c1320 0 16 = true := by decide +kernel
theorem verify1320at16 : fitRange 13 2 0 c1320 16 16 = true := by decide +kernel
theorem verify1320at32 : fitRange 13 2 0 c1320 32 16 = true := by decide +kernel
theorem verify1320at48 : fitRange 13 2 0 c1320 48 16 = true := by decide +kernel
theorem verify1320at64 : fitRange 13 2 0 c1320 64 16 = true := by decide +kernel
theorem verify1320at80 : fitRange 13 2 0 c1320 80 16 = true := by decide +kernel
theorem verify1320at96 : fitRange 13 2 0 c1320 96 16 = true := by decide +kernel
theorem verify1320at112 : fitRange 13 2 0 c1320 112 16 = true := by decide +kernel
theorem verify1320at128 : fitRange 13 2 0 c1320 128 16 = true := by decide +kernel
theorem verify1320at144 : fitRange 13 2 0 c1320 144 16 = true := by decide +kernel
theorem verify1320at160 : fitRange 13 2 0 c1320 160 16 = true := by decide +kernel
theorem verify1320at176 : fitRange 13 2 0 c1320 176 16 = true := by decide +kernel
theorem verify1320at192 : fitRange 13 2 0 c1320 192 16 = true := by decide +kernel
theorem verify1320at208 : fitRange 13 2 0 c1320 208 16 = true := by decide +kernel
theorem verify1320at224 : fitRange 13 2 0 c1320 224 16 = true := by decide +kernel
theorem verify1320at240 : fitRange 13 2 0 c1320 240 16 = true := by decide +kernel
theorem verify1320at256 : fitRange 13 2 0 c1320 256 16 = true := by decide +kernel
theorem verify1320at272 : fitRange 13 2 0 c1320 272 16 = true := by decide +kernel
theorem verify1320at288 : fitRange 13 2 0 c1320 288 16 = true := by decide +kernel
theorem verify1320at304 : fitRange 13 2 0 c1320 304 16 = true := by decide +kernel
theorem verify1320at320 : fitRange 13 2 0 c1320 320 8 = true := by decide +kernel

theorem whole1320 : fitRange 13 2 0 c1320 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1320at0 verify1320at16) (fit_append (x:=16) (y:=16) verify1320at32 verify1320at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1320at64 verify1320at80) (fit_append (x:=16) (y:=16) verify1320at96 verify1320at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1320at128 verify1320at144) (fit_append (x:=16) (y:=16) verify1320at160 verify1320at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1320at192 verify1320at208) (fit_append (x:=16) (y:=16) verify1320at224 verify1320at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1320at256 verify1320at272) (fit_append (x:=16) (y:=16) verify1320at288 verify1320at304)) verify1320at320))
theorem count1320 : c1320.length = 328 := by decide +kernel

theorem fitted1320 : Fitted 13 2 0 EdenSix.c1320 := by
  have h : central 13 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 13 2 0 h) safe1320 whole1320 count1320 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1320
#print axioms EdenTri.Raw.fitted1320
