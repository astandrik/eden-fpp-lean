import TriRawFitBridge
import TriRawVerified
import TriRawAt1410
import S6Raw1410

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1410at0 : fitRange 14 1 0 c1410 0 16 = true := by decide +kernel
theorem verify1410at16 : fitRange 14 1 0 c1410 16 16 = true := by decide +kernel
theorem verify1410at32 : fitRange 14 1 0 c1410 32 16 = true := by decide +kernel
theorem verify1410at48 : fitRange 14 1 0 c1410 48 16 = true := by decide +kernel
theorem verify1410at64 : fitRange 14 1 0 c1410 64 16 = true := by decide +kernel
theorem verify1410at80 : fitRange 14 1 0 c1410 80 16 = true := by decide +kernel
theorem verify1410at96 : fitRange 14 1 0 c1410 96 16 = true := by decide +kernel
theorem verify1410at112 : fitRange 14 1 0 c1410 112 16 = true := by decide +kernel
theorem verify1410at128 : fitRange 14 1 0 c1410 128 16 = true := by decide +kernel
theorem verify1410at144 : fitRange 14 1 0 c1410 144 16 = true := by decide +kernel
theorem verify1410at160 : fitRange 14 1 0 c1410 160 16 = true := by decide +kernel
theorem verify1410at176 : fitRange 14 1 0 c1410 176 16 = true := by decide +kernel
theorem verify1410at192 : fitRange 14 1 0 c1410 192 16 = true := by decide +kernel
theorem verify1410at208 : fitRange 14 1 0 c1410 208 16 = true := by decide +kernel
theorem verify1410at224 : fitRange 14 1 0 c1410 224 16 = true := by decide +kernel
theorem verify1410at240 : fitRange 14 1 0 c1410 240 16 = true := by decide +kernel
theorem verify1410at256 : fitRange 14 1 0 c1410 256 16 = true := by decide +kernel
theorem verify1410at272 : fitRange 14 1 0 c1410 272 16 = true := by decide +kernel
theorem verify1410at288 : fitRange 14 1 0 c1410 288 16 = true := by decide +kernel
theorem verify1410at304 : fitRange 14 1 0 c1410 304 16 = true := by decide +kernel
theorem verify1410at320 : fitRange 14 1 0 c1410 320 12 = true := by decide +kernel

theorem whole1410 : fitRange 14 1 0 c1410 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1410at0 verify1410at16) (fit_append (x:=16) (y:=16) verify1410at32 verify1410at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1410at64 verify1410at80) (fit_append (x:=16) (y:=16) verify1410at96 verify1410at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1410at128 verify1410at144) (fit_append (x:=16) (y:=16) verify1410at160 verify1410at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1410at192 verify1410at208) (fit_append (x:=16) (y:=16) verify1410at224 verify1410at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1410at256 verify1410at272) (fit_append (x:=16) (y:=16) verify1410at288 verify1410at304)) verify1410at320))
theorem count1410 : c1410.length = 332 := by decide +kernel

theorem fitted1410 : Fitted 14 1 0 EdenSix.c1410 := by
  have h : central 14 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 14 1 0 h) safe1410 whole1410 count1410 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1410
#print axioms EdenTri.Raw.fitted1410
