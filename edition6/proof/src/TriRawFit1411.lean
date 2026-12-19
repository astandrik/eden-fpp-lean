import TriRawFitBridge
import TriRawVerified
import TriRawAt1411
import S6Raw1411

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1411at0 : fitRange 14 1 1 c1411 0 16 = true := by decide +kernel
theorem verify1411at16 : fitRange 14 1 1 c1411 16 16 = true := by decide +kernel
theorem verify1411at32 : fitRange 14 1 1 c1411 32 16 = true := by decide +kernel
theorem verify1411at48 : fitRange 14 1 1 c1411 48 16 = true := by decide +kernel
theorem verify1411at64 : fitRange 14 1 1 c1411 64 16 = true := by decide +kernel
theorem verify1411at80 : fitRange 14 1 1 c1411 80 16 = true := by decide +kernel
theorem verify1411at96 : fitRange 14 1 1 c1411 96 16 = true := by decide +kernel
theorem verify1411at112 : fitRange 14 1 1 c1411 112 16 = true := by decide +kernel
theorem verify1411at128 : fitRange 14 1 1 c1411 128 16 = true := by decide +kernel
theorem verify1411at144 : fitRange 14 1 1 c1411 144 16 = true := by decide +kernel
theorem verify1411at160 : fitRange 14 1 1 c1411 160 16 = true := by decide +kernel
theorem verify1411at176 : fitRange 14 1 1 c1411 176 16 = true := by decide +kernel
theorem verify1411at192 : fitRange 14 1 1 c1411 192 16 = true := by decide +kernel
theorem verify1411at208 : fitRange 14 1 1 c1411 208 16 = true := by decide +kernel
theorem verify1411at224 : fitRange 14 1 1 c1411 224 16 = true := by decide +kernel
theorem verify1411at240 : fitRange 14 1 1 c1411 240 16 = true := by decide +kernel
theorem verify1411at256 : fitRange 14 1 1 c1411 256 16 = true := by decide +kernel
theorem verify1411at272 : fitRange 14 1 1 c1411 272 16 = true := by decide +kernel
theorem verify1411at288 : fitRange 14 1 1 c1411 288 16 = true := by decide +kernel
theorem verify1411at304 : fitRange 14 1 1 c1411 304 16 = true := by decide +kernel
theorem verify1411at320 : fitRange 14 1 1 c1411 320 12 = true := by decide +kernel

theorem whole1411 : fitRange 14 1 1 c1411 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1411at0 verify1411at16) (fit_append (x:=16) (y:=16) verify1411at32 verify1411at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1411at64 verify1411at80) (fit_append (x:=16) (y:=16) verify1411at96 verify1411at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1411at128 verify1411at144) (fit_append (x:=16) (y:=16) verify1411at160 verify1411at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1411at192 verify1411at208) (fit_append (x:=16) (y:=16) verify1411at224 verify1411at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1411at256 verify1411at272) (fit_append (x:=16) (y:=16) verify1411at288 verify1411at304)) verify1411at320))
theorem count1411 : c1411.length = 332 := by decide +kernel

theorem fitted1411 : Fitted 14 1 1 EdenSix.c1411 := by
  have h : central 14 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 14 1 1 h) safe1411 whole1411 count1411 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1411
#print axioms EdenTri.Raw.fitted1411
