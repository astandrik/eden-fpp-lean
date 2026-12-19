import TriRawFitBridge
import TriRawVerified
import TriRawAt1501
import S6Raw1501

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1501at0 : fitRange 15 0 1 c1501 0 16 = true := by decide +kernel
theorem verify1501at16 : fitRange 15 0 1 c1501 16 16 = true := by decide +kernel
theorem verify1501at32 : fitRange 15 0 1 c1501 32 16 = true := by decide +kernel
theorem verify1501at48 : fitRange 15 0 1 c1501 48 16 = true := by decide +kernel
theorem verify1501at64 : fitRange 15 0 1 c1501 64 16 = true := by decide +kernel
theorem verify1501at80 : fitRange 15 0 1 c1501 80 16 = true := by decide +kernel
theorem verify1501at96 : fitRange 15 0 1 c1501 96 16 = true := by decide +kernel
theorem verify1501at112 : fitRange 15 0 1 c1501 112 16 = true := by decide +kernel
theorem verify1501at128 : fitRange 15 0 1 c1501 128 16 = true := by decide +kernel
theorem verify1501at144 : fitRange 15 0 1 c1501 144 16 = true := by decide +kernel
theorem verify1501at160 : fitRange 15 0 1 c1501 160 16 = true := by decide +kernel
theorem verify1501at176 : fitRange 15 0 1 c1501 176 16 = true := by decide +kernel
theorem verify1501at192 : fitRange 15 0 1 c1501 192 16 = true := by decide +kernel
theorem verify1501at208 : fitRange 15 0 1 c1501 208 16 = true := by decide +kernel
theorem verify1501at224 : fitRange 15 0 1 c1501 224 16 = true := by decide +kernel
theorem verify1501at240 : fitRange 15 0 1 c1501 240 16 = true := by decide +kernel
theorem verify1501at256 : fitRange 15 0 1 c1501 256 16 = true := by decide +kernel
theorem verify1501at272 : fitRange 15 0 1 c1501 272 16 = true := by decide +kernel
theorem verify1501at288 : fitRange 15 0 1 c1501 288 16 = true := by decide +kernel
theorem verify1501at304 : fitRange 15 0 1 c1501 304 16 = true := by decide +kernel
theorem verify1501at320 : fitRange 15 0 1 c1501 320 16 = true := by decide +kernel

theorem whole1501 : fitRange 15 0 1 c1501 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1501at0 verify1501at16) (fit_append (x:=16) (y:=16) verify1501at32 verify1501at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1501at64 verify1501at80) (fit_append (x:=16) (y:=16) verify1501at96 verify1501at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1501at128 verify1501at144) (fit_append (x:=16) (y:=16) verify1501at160 verify1501at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1501at192 verify1501at208) (fit_append (x:=16) (y:=16) verify1501at224 verify1501at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1501at256 verify1501at272) (fit_append (x:=16) (y:=16) verify1501at288 verify1501at304)) verify1501at320))
theorem count1501 : c1501.length = 336 := by decide +kernel

theorem fitted1501 : Fitted 15 0 1 EdenSix.c1501 := by
  have h : central 15 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 15 0 1 h) safe1501 whole1501 count1501 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1501
#print axioms EdenTri.Raw.fitted1501
