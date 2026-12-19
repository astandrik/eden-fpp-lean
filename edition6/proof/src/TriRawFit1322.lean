import TriRawFitBridge
import TriRawVerified
import TriRawAt1322
import S6Raw1322

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1322at0 : fitRange 13 2 2 c1322 0 16 = true := by decide +kernel
theorem verify1322at16 : fitRange 13 2 2 c1322 16 16 = true := by decide +kernel
theorem verify1322at32 : fitRange 13 2 2 c1322 32 16 = true := by decide +kernel
theorem verify1322at48 : fitRange 13 2 2 c1322 48 16 = true := by decide +kernel
theorem verify1322at64 : fitRange 13 2 2 c1322 64 16 = true := by decide +kernel
theorem verify1322at80 : fitRange 13 2 2 c1322 80 16 = true := by decide +kernel
theorem verify1322at96 : fitRange 13 2 2 c1322 96 16 = true := by decide +kernel
theorem verify1322at112 : fitRange 13 2 2 c1322 112 16 = true := by decide +kernel
theorem verify1322at128 : fitRange 13 2 2 c1322 128 16 = true := by decide +kernel
theorem verify1322at144 : fitRange 13 2 2 c1322 144 16 = true := by decide +kernel
theorem verify1322at160 : fitRange 13 2 2 c1322 160 16 = true := by decide +kernel
theorem verify1322at176 : fitRange 13 2 2 c1322 176 16 = true := by decide +kernel
theorem verify1322at192 : fitRange 13 2 2 c1322 192 16 = true := by decide +kernel
theorem verify1322at208 : fitRange 13 2 2 c1322 208 16 = true := by decide +kernel
theorem verify1322at224 : fitRange 13 2 2 c1322 224 16 = true := by decide +kernel
theorem verify1322at240 : fitRange 13 2 2 c1322 240 16 = true := by decide +kernel
theorem verify1322at256 : fitRange 13 2 2 c1322 256 16 = true := by decide +kernel
theorem verify1322at272 : fitRange 13 2 2 c1322 272 16 = true := by decide +kernel
theorem verify1322at288 : fitRange 13 2 2 c1322 288 16 = true := by decide +kernel
theorem verify1322at304 : fitRange 13 2 2 c1322 304 16 = true := by decide +kernel
theorem verify1322at320 : fitRange 13 2 2 c1322 320 8 = true := by decide +kernel

theorem whole1322 : fitRange 13 2 2 c1322 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1322at0 verify1322at16) (fit_append (x:=16) (y:=16) verify1322at32 verify1322at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1322at64 verify1322at80) (fit_append (x:=16) (y:=16) verify1322at96 verify1322at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1322at128 verify1322at144) (fit_append (x:=16) (y:=16) verify1322at160 verify1322at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1322at192 verify1322at208) (fit_append (x:=16) (y:=16) verify1322at224 verify1322at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1322at256 verify1322at272) (fit_append (x:=16) (y:=16) verify1322at288 verify1322at304)) verify1322at320))
theorem count1322 : c1322.length = 328 := by decide +kernel

theorem fitted1322 : Fitted 13 2 2 EdenSix.c1322 := by
  have h : central 13 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 13 2 2 h) safe1322 whole1322 count1322 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1322
#print axioms EdenTri.Raw.fitted1322
