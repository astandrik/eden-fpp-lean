import TriRawFitBridge
import TriRawVerified
import TriRawAt1321
import S6Raw1321

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1321at0 : fitRange 13 2 1 c1321 0 16 = true := by decide +kernel
theorem verify1321at16 : fitRange 13 2 1 c1321 16 16 = true := by decide +kernel
theorem verify1321at32 : fitRange 13 2 1 c1321 32 16 = true := by decide +kernel
theorem verify1321at48 : fitRange 13 2 1 c1321 48 16 = true := by decide +kernel
theorem verify1321at64 : fitRange 13 2 1 c1321 64 16 = true := by decide +kernel
theorem verify1321at80 : fitRange 13 2 1 c1321 80 16 = true := by decide +kernel
theorem verify1321at96 : fitRange 13 2 1 c1321 96 16 = true := by decide +kernel
theorem verify1321at112 : fitRange 13 2 1 c1321 112 16 = true := by decide +kernel
theorem verify1321at128 : fitRange 13 2 1 c1321 128 16 = true := by decide +kernel
theorem verify1321at144 : fitRange 13 2 1 c1321 144 16 = true := by decide +kernel
theorem verify1321at160 : fitRange 13 2 1 c1321 160 16 = true := by decide +kernel
theorem verify1321at176 : fitRange 13 2 1 c1321 176 16 = true := by decide +kernel
theorem verify1321at192 : fitRange 13 2 1 c1321 192 16 = true := by decide +kernel
theorem verify1321at208 : fitRange 13 2 1 c1321 208 16 = true := by decide +kernel
theorem verify1321at224 : fitRange 13 2 1 c1321 224 16 = true := by decide +kernel
theorem verify1321at240 : fitRange 13 2 1 c1321 240 16 = true := by decide +kernel
theorem verify1321at256 : fitRange 13 2 1 c1321 256 16 = true := by decide +kernel
theorem verify1321at272 : fitRange 13 2 1 c1321 272 16 = true := by decide +kernel
theorem verify1321at288 : fitRange 13 2 1 c1321 288 16 = true := by decide +kernel
theorem verify1321at304 : fitRange 13 2 1 c1321 304 16 = true := by decide +kernel
theorem verify1321at320 : fitRange 13 2 1 c1321 320 8 = true := by decide +kernel

theorem whole1321 : fitRange 13 2 1 c1321 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1321at0 verify1321at16) (fit_append (x:=16) (y:=16) verify1321at32 verify1321at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1321at64 verify1321at80) (fit_append (x:=16) (y:=16) verify1321at96 verify1321at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1321at128 verify1321at144) (fit_append (x:=16) (y:=16) verify1321at160 verify1321at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1321at192 verify1321at208) (fit_append (x:=16) (y:=16) verify1321at224 verify1321at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1321at256 verify1321at272) (fit_append (x:=16) (y:=16) verify1321at288 verify1321at304)) verify1321at320))
theorem count1321 : c1321.length = 328 := by decide +kernel

theorem fitted1321 : Fitted 13 2 1 EdenSix.c1321 := by
  have h : central 13 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 13 2 1 h) safe1321 whole1321 count1321 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1321
#print axioms EdenTri.Raw.fitted1321
