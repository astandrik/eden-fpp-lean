import TriRawFitBridge
import TriRawVerified
import TriRawAt1500
import S6Raw1500

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1500at0 : fitRange 15 0 0 c1500 0 16 = true := by decide +kernel
theorem verify1500at16 : fitRange 15 0 0 c1500 16 16 = true := by decide +kernel
theorem verify1500at32 : fitRange 15 0 0 c1500 32 16 = true := by decide +kernel
theorem verify1500at48 : fitRange 15 0 0 c1500 48 16 = true := by decide +kernel
theorem verify1500at64 : fitRange 15 0 0 c1500 64 16 = true := by decide +kernel
theorem verify1500at80 : fitRange 15 0 0 c1500 80 16 = true := by decide +kernel
theorem verify1500at96 : fitRange 15 0 0 c1500 96 16 = true := by decide +kernel
theorem verify1500at112 : fitRange 15 0 0 c1500 112 16 = true := by decide +kernel
theorem verify1500at128 : fitRange 15 0 0 c1500 128 16 = true := by decide +kernel
theorem verify1500at144 : fitRange 15 0 0 c1500 144 16 = true := by decide +kernel
theorem verify1500at160 : fitRange 15 0 0 c1500 160 16 = true := by decide +kernel
theorem verify1500at176 : fitRange 15 0 0 c1500 176 16 = true := by decide +kernel
theorem verify1500at192 : fitRange 15 0 0 c1500 192 16 = true := by decide +kernel
theorem verify1500at208 : fitRange 15 0 0 c1500 208 16 = true := by decide +kernel
theorem verify1500at224 : fitRange 15 0 0 c1500 224 16 = true := by decide +kernel
theorem verify1500at240 : fitRange 15 0 0 c1500 240 16 = true := by decide +kernel
theorem verify1500at256 : fitRange 15 0 0 c1500 256 16 = true := by decide +kernel
theorem verify1500at272 : fitRange 15 0 0 c1500 272 16 = true := by decide +kernel
theorem verify1500at288 : fitRange 15 0 0 c1500 288 16 = true := by decide +kernel
theorem verify1500at304 : fitRange 15 0 0 c1500 304 16 = true := by decide +kernel
theorem verify1500at320 : fitRange 15 0 0 c1500 320 16 = true := by decide +kernel

theorem whole1500 : fitRange 15 0 0 c1500 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1500at0 verify1500at16) (fit_append (x:=16) (y:=16) verify1500at32 verify1500at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1500at64 verify1500at80) (fit_append (x:=16) (y:=16) verify1500at96 verify1500at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1500at128 verify1500at144) (fit_append (x:=16) (y:=16) verify1500at160 verify1500at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1500at192 verify1500at208) (fit_append (x:=16) (y:=16) verify1500at224 verify1500at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1500at256 verify1500at272) (fit_append (x:=16) (y:=16) verify1500at288 verify1500at304)) verify1500at320))
theorem count1500 : c1500.length = 336 := by decide +kernel

theorem fitted1500 : Fitted 15 0 0 EdenSix.c1500 := by
  have h : central 15 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 15 0 0 h) safe1500 whole1500 count1500 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1500
#print axioms EdenTri.Raw.fitted1500
