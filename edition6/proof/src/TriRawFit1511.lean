import TriRawFitBridge
import TriRawVerified
import TriRawAt1511
import S6Raw1511

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1511at0 : fitRange 15 1 1 c1511 0 16 = true := by decide +kernel
theorem verify1511at16 : fitRange 15 1 1 c1511 16 16 = true := by decide +kernel
theorem verify1511at32 : fitRange 15 1 1 c1511 32 16 = true := by decide +kernel
theorem verify1511at48 : fitRange 15 1 1 c1511 48 16 = true := by decide +kernel
theorem verify1511at64 : fitRange 15 1 1 c1511 64 16 = true := by decide +kernel
theorem verify1511at80 : fitRange 15 1 1 c1511 80 16 = true := by decide +kernel
theorem verify1511at96 : fitRange 15 1 1 c1511 96 16 = true := by decide +kernel
theorem verify1511at112 : fitRange 15 1 1 c1511 112 16 = true := by decide +kernel
theorem verify1511at128 : fitRange 15 1 1 c1511 128 16 = true := by decide +kernel
theorem verify1511at144 : fitRange 15 1 1 c1511 144 16 = true := by decide +kernel
theorem verify1511at160 : fitRange 15 1 1 c1511 160 16 = true := by decide +kernel
theorem verify1511at176 : fitRange 15 1 1 c1511 176 16 = true := by decide +kernel
theorem verify1511at192 : fitRange 15 1 1 c1511 192 16 = true := by decide +kernel
theorem verify1511at208 : fitRange 15 1 1 c1511 208 16 = true := by decide +kernel
theorem verify1511at224 : fitRange 15 1 1 c1511 224 16 = true := by decide +kernel
theorem verify1511at240 : fitRange 15 1 1 c1511 240 16 = true := by decide +kernel
theorem verify1511at256 : fitRange 15 1 1 c1511 256 16 = true := by decide +kernel
theorem verify1511at272 : fitRange 15 1 1 c1511 272 16 = true := by decide +kernel
theorem verify1511at288 : fitRange 15 1 1 c1511 288 16 = true := by decide +kernel
theorem verify1511at304 : fitRange 15 1 1 c1511 304 16 = true := by decide +kernel
theorem verify1511at320 : fitRange 15 1 1 c1511 320 16 = true := by decide +kernel

theorem whole1511 : fitRange 15 1 1 c1511 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1511at0 verify1511at16) (fit_append (x:=16) (y:=16) verify1511at32 verify1511at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1511at64 verify1511at80) (fit_append (x:=16) (y:=16) verify1511at96 verify1511at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1511at128 verify1511at144) (fit_append (x:=16) (y:=16) verify1511at160 verify1511at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1511at192 verify1511at208) (fit_append (x:=16) (y:=16) verify1511at224 verify1511at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1511at256 verify1511at272) (fit_append (x:=16) (y:=16) verify1511at288 verify1511at304)) verify1511at320))
theorem count1511 : c1511.length = 336 := by decide +kernel

theorem fitted1511 : Fitted 15 1 1 EdenSix.c1511 := by
  have h : central 15 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 15 1 1 h) safe1511 whole1511 count1511 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1511
#print axioms EdenTri.Raw.fitted1511
