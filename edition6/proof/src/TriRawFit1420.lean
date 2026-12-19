import TriRawFitBridge
import TriRawVerified
import TriRawAt1420
import S6Raw1420

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1420at0 : fitRange 14 2 0 c1420 0 16 = true := by decide +kernel
theorem verify1420at16 : fitRange 14 2 0 c1420 16 16 = true := by decide +kernel
theorem verify1420at32 : fitRange 14 2 0 c1420 32 16 = true := by decide +kernel
theorem verify1420at48 : fitRange 14 2 0 c1420 48 16 = true := by decide +kernel
theorem verify1420at64 : fitRange 14 2 0 c1420 64 16 = true := by decide +kernel
theorem verify1420at80 : fitRange 14 2 0 c1420 80 16 = true := by decide +kernel
theorem verify1420at96 : fitRange 14 2 0 c1420 96 16 = true := by decide +kernel
theorem verify1420at112 : fitRange 14 2 0 c1420 112 16 = true := by decide +kernel
theorem verify1420at128 : fitRange 14 2 0 c1420 128 16 = true := by decide +kernel
theorem verify1420at144 : fitRange 14 2 0 c1420 144 16 = true := by decide +kernel
theorem verify1420at160 : fitRange 14 2 0 c1420 160 16 = true := by decide +kernel
theorem verify1420at176 : fitRange 14 2 0 c1420 176 16 = true := by decide +kernel
theorem verify1420at192 : fitRange 14 2 0 c1420 192 16 = true := by decide +kernel
theorem verify1420at208 : fitRange 14 2 0 c1420 208 16 = true := by decide +kernel
theorem verify1420at224 : fitRange 14 2 0 c1420 224 16 = true := by decide +kernel
theorem verify1420at240 : fitRange 14 2 0 c1420 240 16 = true := by decide +kernel
theorem verify1420at256 : fitRange 14 2 0 c1420 256 16 = true := by decide +kernel
theorem verify1420at272 : fitRange 14 2 0 c1420 272 16 = true := by decide +kernel
theorem verify1420at288 : fitRange 14 2 0 c1420 288 16 = true := by decide +kernel
theorem verify1420at304 : fitRange 14 2 0 c1420 304 16 = true := by decide +kernel
theorem verify1420at320 : fitRange 14 2 0 c1420 320 12 = true := by decide +kernel

theorem whole1420 : fitRange 14 2 0 c1420 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1420at0 verify1420at16) (fit_append (x:=16) (y:=16) verify1420at32 verify1420at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1420at64 verify1420at80) (fit_append (x:=16) (y:=16) verify1420at96 verify1420at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1420at128 verify1420at144) (fit_append (x:=16) (y:=16) verify1420at160 verify1420at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1420at192 verify1420at208) (fit_append (x:=16) (y:=16) verify1420at224 verify1420at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1420at256 verify1420at272) (fit_append (x:=16) (y:=16) verify1420at288 verify1420at304)) verify1420at320))
theorem count1420 : c1420.length = 332 := by decide +kernel

theorem fitted1420 : Fitted 14 2 0 EdenSix.c1420 := by
  have h : central 14 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 14 2 0 h) safe1420 whole1420 count1420 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1420
#print axioms EdenTri.Raw.fitted1420
