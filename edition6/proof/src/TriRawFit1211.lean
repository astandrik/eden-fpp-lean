import TriRawFitBridge
import TriRawVerified
import TriRawAt1211
import S6Raw1211

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1211at0 : fitRange 12 1 1 c1211 0 16 = true := by decide +kernel
theorem verify1211at16 : fitRange 12 1 1 c1211 16 16 = true := by decide +kernel
theorem verify1211at32 : fitRange 12 1 1 c1211 32 16 = true := by decide +kernel
theorem verify1211at48 : fitRange 12 1 1 c1211 48 16 = true := by decide +kernel
theorem verify1211at64 : fitRange 12 1 1 c1211 64 16 = true := by decide +kernel
theorem verify1211at80 : fitRange 12 1 1 c1211 80 16 = true := by decide +kernel
theorem verify1211at96 : fitRange 12 1 1 c1211 96 16 = true := by decide +kernel
theorem verify1211at112 : fitRange 12 1 1 c1211 112 16 = true := by decide +kernel
theorem verify1211at128 : fitRange 12 1 1 c1211 128 16 = true := by decide +kernel
theorem verify1211at144 : fitRange 12 1 1 c1211 144 16 = true := by decide +kernel
theorem verify1211at160 : fitRange 12 1 1 c1211 160 16 = true := by decide +kernel
theorem verify1211at176 : fitRange 12 1 1 c1211 176 16 = true := by decide +kernel
theorem verify1211at192 : fitRange 12 1 1 c1211 192 16 = true := by decide +kernel
theorem verify1211at208 : fitRange 12 1 1 c1211 208 16 = true := by decide +kernel
theorem verify1211at224 : fitRange 12 1 1 c1211 224 16 = true := by decide +kernel
theorem verify1211at240 : fitRange 12 1 1 c1211 240 16 = true := by decide +kernel
theorem verify1211at256 : fitRange 12 1 1 c1211 256 16 = true := by decide +kernel
theorem verify1211at272 : fitRange 12 1 1 c1211 272 16 = true := by decide +kernel
theorem verify1211at288 : fitRange 12 1 1 c1211 288 16 = true := by decide +kernel
theorem verify1211at304 : fitRange 12 1 1 c1211 304 16 = true := by decide +kernel
theorem verify1211at320 : fitRange 12 1 1 c1211 320 4 = true := by decide +kernel

theorem whole1211 : fitRange 12 1 1 c1211 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1211at0 verify1211at16) (fit_append (x:=16) (y:=16) verify1211at32 verify1211at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1211at64 verify1211at80) (fit_append (x:=16) (y:=16) verify1211at96 verify1211at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1211at128 verify1211at144) (fit_append (x:=16) (y:=16) verify1211at160 verify1211at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1211at192 verify1211at208) (fit_append (x:=16) (y:=16) verify1211at224 verify1211at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1211at256 verify1211at272) (fit_append (x:=16) (y:=16) verify1211at288 verify1211at304)) verify1211at320))
theorem count1211 : c1211.length = 324 := by decide +kernel

theorem fitted1211 : Fitted 12 1 1 EdenSix.c1211 := by
  have h : central 12 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 12 1 1 h) safe1211 whole1211 count1211 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1211
#print axioms EdenTri.Raw.fitted1211
