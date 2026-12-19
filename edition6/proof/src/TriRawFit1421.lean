import TriRawFitBridge
import TriRawVerified
import TriRawAt1421
import S6Raw1421

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1421at0 : fitRange 14 2 1 c1421 0 16 = true := by decide +kernel
theorem verify1421at16 : fitRange 14 2 1 c1421 16 16 = true := by decide +kernel
theorem verify1421at32 : fitRange 14 2 1 c1421 32 16 = true := by decide +kernel
theorem verify1421at48 : fitRange 14 2 1 c1421 48 16 = true := by decide +kernel
theorem verify1421at64 : fitRange 14 2 1 c1421 64 16 = true := by decide +kernel
theorem verify1421at80 : fitRange 14 2 1 c1421 80 16 = true := by decide +kernel
theorem verify1421at96 : fitRange 14 2 1 c1421 96 16 = true := by decide +kernel
theorem verify1421at112 : fitRange 14 2 1 c1421 112 16 = true := by decide +kernel
theorem verify1421at128 : fitRange 14 2 1 c1421 128 16 = true := by decide +kernel
theorem verify1421at144 : fitRange 14 2 1 c1421 144 16 = true := by decide +kernel
theorem verify1421at160 : fitRange 14 2 1 c1421 160 16 = true := by decide +kernel
theorem verify1421at176 : fitRange 14 2 1 c1421 176 16 = true := by decide +kernel
theorem verify1421at192 : fitRange 14 2 1 c1421 192 16 = true := by decide +kernel
theorem verify1421at208 : fitRange 14 2 1 c1421 208 16 = true := by decide +kernel
theorem verify1421at224 : fitRange 14 2 1 c1421 224 16 = true := by decide +kernel
theorem verify1421at240 : fitRange 14 2 1 c1421 240 16 = true := by decide +kernel
theorem verify1421at256 : fitRange 14 2 1 c1421 256 16 = true := by decide +kernel
theorem verify1421at272 : fitRange 14 2 1 c1421 272 16 = true := by decide +kernel
theorem verify1421at288 : fitRange 14 2 1 c1421 288 16 = true := by decide +kernel
theorem verify1421at304 : fitRange 14 2 1 c1421 304 16 = true := by decide +kernel
theorem verify1421at320 : fitRange 14 2 1 c1421 320 12 = true := by decide +kernel

theorem whole1421 : fitRange 14 2 1 c1421 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1421at0 verify1421at16) (fit_append (x:=16) (y:=16) verify1421at32 verify1421at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1421at64 verify1421at80) (fit_append (x:=16) (y:=16) verify1421at96 verify1421at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1421at128 verify1421at144) (fit_append (x:=16) (y:=16) verify1421at160 verify1421at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1421at192 verify1421at208) (fit_append (x:=16) (y:=16) verify1421at224 verify1421at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1421at256 verify1421at272) (fit_append (x:=16) (y:=16) verify1421at288 verify1421at304)) verify1421at320))
theorem count1421 : c1421.length = 332 := by decide +kernel

theorem fitted1421 : Fitted 14 2 1 EdenSix.c1421 := by
  have h : central 14 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 14 2 1 h) safe1421 whole1421 count1421 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1421
#print axioms EdenTri.Raw.fitted1421
