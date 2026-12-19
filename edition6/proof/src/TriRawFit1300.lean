import TriRawFitBridge
import TriRawVerified
import TriRawAt1300
import S6Raw1300

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1300at0 : fitRange 13 0 0 c1300 0 16 = true := by decide +kernel
theorem verify1300at16 : fitRange 13 0 0 c1300 16 16 = true := by decide +kernel
theorem verify1300at32 : fitRange 13 0 0 c1300 32 16 = true := by decide +kernel
theorem verify1300at48 : fitRange 13 0 0 c1300 48 16 = true := by decide +kernel
theorem verify1300at64 : fitRange 13 0 0 c1300 64 16 = true := by decide +kernel
theorem verify1300at80 : fitRange 13 0 0 c1300 80 16 = true := by decide +kernel
theorem verify1300at96 : fitRange 13 0 0 c1300 96 16 = true := by decide +kernel
theorem verify1300at112 : fitRange 13 0 0 c1300 112 16 = true := by decide +kernel
theorem verify1300at128 : fitRange 13 0 0 c1300 128 16 = true := by decide +kernel
theorem verify1300at144 : fitRange 13 0 0 c1300 144 16 = true := by decide +kernel
theorem verify1300at160 : fitRange 13 0 0 c1300 160 16 = true := by decide +kernel
theorem verify1300at176 : fitRange 13 0 0 c1300 176 16 = true := by decide +kernel
theorem verify1300at192 : fitRange 13 0 0 c1300 192 16 = true := by decide +kernel
theorem verify1300at208 : fitRange 13 0 0 c1300 208 16 = true := by decide +kernel
theorem verify1300at224 : fitRange 13 0 0 c1300 224 16 = true := by decide +kernel
theorem verify1300at240 : fitRange 13 0 0 c1300 240 16 = true := by decide +kernel
theorem verify1300at256 : fitRange 13 0 0 c1300 256 16 = true := by decide +kernel
theorem verify1300at272 : fitRange 13 0 0 c1300 272 16 = true := by decide +kernel
theorem verify1300at288 : fitRange 13 0 0 c1300 288 16 = true := by decide +kernel
theorem verify1300at304 : fitRange 13 0 0 c1300 304 16 = true := by decide +kernel
theorem verify1300at320 : fitRange 13 0 0 c1300 320 8 = true := by decide +kernel

theorem whole1300 : fitRange 13 0 0 c1300 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1300at0 verify1300at16) (fit_append (x:=16) (y:=16) verify1300at32 verify1300at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1300at64 verify1300at80) (fit_append (x:=16) (y:=16) verify1300at96 verify1300at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1300at128 verify1300at144) (fit_append (x:=16) (y:=16) verify1300at160 verify1300at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1300at192 verify1300at208) (fit_append (x:=16) (y:=16) verify1300at224 verify1300at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1300at256 verify1300at272) (fit_append (x:=16) (y:=16) verify1300at288 verify1300at304)) verify1300at320))
theorem count1300 : c1300.length = 328 := by decide +kernel

theorem fitted1300 : Fitted 13 0 0 EdenSix.c1300 := by
  have h : central 13 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 13 0 0 h) safe1300 whole1300 count1300 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1300
#print axioms EdenTri.Raw.fitted1300
