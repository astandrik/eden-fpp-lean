import TriRawFitBridge
import TriRawVerified
import TriRawAt1402
import S6Raw1402

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1402at0 : fitRange 14 0 2 c1402 0 16 = true := by decide +kernel
theorem verify1402at16 : fitRange 14 0 2 c1402 16 16 = true := by decide +kernel
theorem verify1402at32 : fitRange 14 0 2 c1402 32 16 = true := by decide +kernel
theorem verify1402at48 : fitRange 14 0 2 c1402 48 16 = true := by decide +kernel
theorem verify1402at64 : fitRange 14 0 2 c1402 64 16 = true := by decide +kernel
theorem verify1402at80 : fitRange 14 0 2 c1402 80 16 = true := by decide +kernel
theorem verify1402at96 : fitRange 14 0 2 c1402 96 16 = true := by decide +kernel
theorem verify1402at112 : fitRange 14 0 2 c1402 112 16 = true := by decide +kernel
theorem verify1402at128 : fitRange 14 0 2 c1402 128 16 = true := by decide +kernel
theorem verify1402at144 : fitRange 14 0 2 c1402 144 16 = true := by decide +kernel
theorem verify1402at160 : fitRange 14 0 2 c1402 160 16 = true := by decide +kernel
theorem verify1402at176 : fitRange 14 0 2 c1402 176 16 = true := by decide +kernel
theorem verify1402at192 : fitRange 14 0 2 c1402 192 16 = true := by decide +kernel
theorem verify1402at208 : fitRange 14 0 2 c1402 208 16 = true := by decide +kernel
theorem verify1402at224 : fitRange 14 0 2 c1402 224 16 = true := by decide +kernel
theorem verify1402at240 : fitRange 14 0 2 c1402 240 16 = true := by decide +kernel
theorem verify1402at256 : fitRange 14 0 2 c1402 256 16 = true := by decide +kernel
theorem verify1402at272 : fitRange 14 0 2 c1402 272 16 = true := by decide +kernel
theorem verify1402at288 : fitRange 14 0 2 c1402 288 16 = true := by decide +kernel
theorem verify1402at304 : fitRange 14 0 2 c1402 304 16 = true := by decide +kernel
theorem verify1402at320 : fitRange 14 0 2 c1402 320 12 = true := by decide +kernel

theorem whole1402 : fitRange 14 0 2 c1402 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1402at0 verify1402at16) (fit_append (x:=16) (y:=16) verify1402at32 verify1402at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1402at64 verify1402at80) (fit_append (x:=16) (y:=16) verify1402at96 verify1402at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1402at128 verify1402at144) (fit_append (x:=16) (y:=16) verify1402at160 verify1402at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1402at192 verify1402at208) (fit_append (x:=16) (y:=16) verify1402at224 verify1402at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1402at256 verify1402at272) (fit_append (x:=16) (y:=16) verify1402at288 verify1402at304)) verify1402at320))
theorem count1402 : c1402.length = 332 := by decide +kernel

theorem fitted1402 : Fitted 14 0 2 EdenSix.c1402 := by
  have h : central 14 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 14 0 2 h) safe1402 whole1402 count1402 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1402
#print axioms EdenTri.Raw.fitted1402
