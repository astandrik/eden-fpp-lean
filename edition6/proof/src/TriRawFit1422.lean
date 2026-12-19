import TriRawFitBridge
import TriRawVerified
import TriRawAt1422
import S6Raw1422

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1422at0 : fitRange 14 2 2 c1422 0 16 = true := by decide +kernel
theorem verify1422at16 : fitRange 14 2 2 c1422 16 16 = true := by decide +kernel
theorem verify1422at32 : fitRange 14 2 2 c1422 32 16 = true := by decide +kernel
theorem verify1422at48 : fitRange 14 2 2 c1422 48 16 = true := by decide +kernel
theorem verify1422at64 : fitRange 14 2 2 c1422 64 16 = true := by decide +kernel
theorem verify1422at80 : fitRange 14 2 2 c1422 80 16 = true := by decide +kernel
theorem verify1422at96 : fitRange 14 2 2 c1422 96 16 = true := by decide +kernel
theorem verify1422at112 : fitRange 14 2 2 c1422 112 16 = true := by decide +kernel
theorem verify1422at128 : fitRange 14 2 2 c1422 128 16 = true := by decide +kernel
theorem verify1422at144 : fitRange 14 2 2 c1422 144 16 = true := by decide +kernel
theorem verify1422at160 : fitRange 14 2 2 c1422 160 16 = true := by decide +kernel
theorem verify1422at176 : fitRange 14 2 2 c1422 176 16 = true := by decide +kernel
theorem verify1422at192 : fitRange 14 2 2 c1422 192 16 = true := by decide +kernel
theorem verify1422at208 : fitRange 14 2 2 c1422 208 16 = true := by decide +kernel
theorem verify1422at224 : fitRange 14 2 2 c1422 224 16 = true := by decide +kernel
theorem verify1422at240 : fitRange 14 2 2 c1422 240 16 = true := by decide +kernel
theorem verify1422at256 : fitRange 14 2 2 c1422 256 16 = true := by decide +kernel
theorem verify1422at272 : fitRange 14 2 2 c1422 272 16 = true := by decide +kernel
theorem verify1422at288 : fitRange 14 2 2 c1422 288 16 = true := by decide +kernel
theorem verify1422at304 : fitRange 14 2 2 c1422 304 16 = true := by decide +kernel
theorem verify1422at320 : fitRange 14 2 2 c1422 320 12 = true := by decide +kernel

theorem whole1422 : fitRange 14 2 2 c1422 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1422at0 verify1422at16) (fit_append (x:=16) (y:=16) verify1422at32 verify1422at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1422at64 verify1422at80) (fit_append (x:=16) (y:=16) verify1422at96 verify1422at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1422at128 verify1422at144) (fit_append (x:=16) (y:=16) verify1422at160 verify1422at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1422at192 verify1422at208) (fit_append (x:=16) (y:=16) verify1422at224 verify1422at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1422at256 verify1422at272) (fit_append (x:=16) (y:=16) verify1422at288 verify1422at304)) verify1422at320))
theorem count1422 : c1422.length = 332 := by decide +kernel

theorem fitted1422 : Fitted 14 2 2 EdenSix.c1422 := by
  have h : central 14 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 14 2 2 h) safe1422 whole1422 count1422 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1422
#print axioms EdenTri.Raw.fitted1422
