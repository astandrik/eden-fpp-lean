import TriRawFitBridge
import TriRawVerified
import TriRawAt1201
import S6Raw1201

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1201at0 : fitRange 12 0 1 c1201 0 16 = true := by decide +kernel
theorem verify1201at16 : fitRange 12 0 1 c1201 16 16 = true := by decide +kernel
theorem verify1201at32 : fitRange 12 0 1 c1201 32 16 = true := by decide +kernel
theorem verify1201at48 : fitRange 12 0 1 c1201 48 16 = true := by decide +kernel
theorem verify1201at64 : fitRange 12 0 1 c1201 64 16 = true := by decide +kernel
theorem verify1201at80 : fitRange 12 0 1 c1201 80 16 = true := by decide +kernel
theorem verify1201at96 : fitRange 12 0 1 c1201 96 16 = true := by decide +kernel
theorem verify1201at112 : fitRange 12 0 1 c1201 112 16 = true := by decide +kernel
theorem verify1201at128 : fitRange 12 0 1 c1201 128 16 = true := by decide +kernel
theorem verify1201at144 : fitRange 12 0 1 c1201 144 16 = true := by decide +kernel
theorem verify1201at160 : fitRange 12 0 1 c1201 160 16 = true := by decide +kernel
theorem verify1201at176 : fitRange 12 0 1 c1201 176 16 = true := by decide +kernel
theorem verify1201at192 : fitRange 12 0 1 c1201 192 16 = true := by decide +kernel
theorem verify1201at208 : fitRange 12 0 1 c1201 208 16 = true := by decide +kernel
theorem verify1201at224 : fitRange 12 0 1 c1201 224 16 = true := by decide +kernel
theorem verify1201at240 : fitRange 12 0 1 c1201 240 16 = true := by decide +kernel
theorem verify1201at256 : fitRange 12 0 1 c1201 256 16 = true := by decide +kernel
theorem verify1201at272 : fitRange 12 0 1 c1201 272 16 = true := by decide +kernel
theorem verify1201at288 : fitRange 12 0 1 c1201 288 16 = true := by decide +kernel
theorem verify1201at304 : fitRange 12 0 1 c1201 304 16 = true := by decide +kernel
theorem verify1201at320 : fitRange 12 0 1 c1201 320 4 = true := by decide +kernel

theorem whole1201 : fitRange 12 0 1 c1201 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1201at0 verify1201at16) (fit_append (x:=16) (y:=16) verify1201at32 verify1201at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1201at64 verify1201at80) (fit_append (x:=16) (y:=16) verify1201at96 verify1201at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1201at128 verify1201at144) (fit_append (x:=16) (y:=16) verify1201at160 verify1201at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1201at192 verify1201at208) (fit_append (x:=16) (y:=16) verify1201at224 verify1201at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1201at256 verify1201at272) (fit_append (x:=16) (y:=16) verify1201at288 verify1201at304)) verify1201at320))
theorem count1201 : c1201.length = 324 := by decide +kernel

theorem fitted1201 : Fitted 12 0 1 EdenSix.c1201 := by
  have h : central 12 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 12 0 1 h) safe1201 whole1201 count1201 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1201
#print axioms EdenTri.Raw.fitted1201
