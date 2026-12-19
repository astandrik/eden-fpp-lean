import TriRawFitBridge
import TriRawVerified
import TriRawAt1510
import S6Raw1510

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1510at0 : fitRange 15 1 0 c1510 0 16 = true := by decide +kernel
theorem verify1510at16 : fitRange 15 1 0 c1510 16 16 = true := by decide +kernel
theorem verify1510at32 : fitRange 15 1 0 c1510 32 16 = true := by decide +kernel
theorem verify1510at48 : fitRange 15 1 0 c1510 48 16 = true := by decide +kernel
theorem verify1510at64 : fitRange 15 1 0 c1510 64 16 = true := by decide +kernel
theorem verify1510at80 : fitRange 15 1 0 c1510 80 16 = true := by decide +kernel
theorem verify1510at96 : fitRange 15 1 0 c1510 96 16 = true := by decide +kernel
theorem verify1510at112 : fitRange 15 1 0 c1510 112 16 = true := by decide +kernel
theorem verify1510at128 : fitRange 15 1 0 c1510 128 16 = true := by decide +kernel
theorem verify1510at144 : fitRange 15 1 0 c1510 144 16 = true := by decide +kernel
theorem verify1510at160 : fitRange 15 1 0 c1510 160 16 = true := by decide +kernel
theorem verify1510at176 : fitRange 15 1 0 c1510 176 16 = true := by decide +kernel
theorem verify1510at192 : fitRange 15 1 0 c1510 192 16 = true := by decide +kernel
theorem verify1510at208 : fitRange 15 1 0 c1510 208 16 = true := by decide +kernel
theorem verify1510at224 : fitRange 15 1 0 c1510 224 16 = true := by decide +kernel
theorem verify1510at240 : fitRange 15 1 0 c1510 240 16 = true := by decide +kernel
theorem verify1510at256 : fitRange 15 1 0 c1510 256 16 = true := by decide +kernel
theorem verify1510at272 : fitRange 15 1 0 c1510 272 16 = true := by decide +kernel
theorem verify1510at288 : fitRange 15 1 0 c1510 288 16 = true := by decide +kernel
theorem verify1510at304 : fitRange 15 1 0 c1510 304 16 = true := by decide +kernel
theorem verify1510at320 : fitRange 15 1 0 c1510 320 16 = true := by decide +kernel

theorem whole1510 : fitRange 15 1 0 c1510 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1510at0 verify1510at16) (fit_append (x:=16) (y:=16) verify1510at32 verify1510at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1510at64 verify1510at80) (fit_append (x:=16) (y:=16) verify1510at96 verify1510at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1510at128 verify1510at144) (fit_append (x:=16) (y:=16) verify1510at160 verify1510at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1510at192 verify1510at208) (fit_append (x:=16) (y:=16) verify1510at224 verify1510at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1510at256 verify1510at272) (fit_append (x:=16) (y:=16) verify1510at288 verify1510at304)) verify1510at320))
theorem count1510 : c1510.length = 336 := by decide +kernel

theorem fitted1510 : Fitted 15 1 0 EdenSix.c1510 := by
  have h : central 15 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 15 1 0 h) safe1510 whole1510 count1510 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1510
#print axioms EdenTri.Raw.fitted1510
