import TriRawFitBridge
import TriRawVerified
import TriRawAt1002
import S6Raw1002

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1002at0 : fitRange 10 0 2 c1002 0 16 = true := by decide +kernel
theorem verify1002at16 : fitRange 10 0 2 c1002 16 16 = true := by decide +kernel
theorem verify1002at32 : fitRange 10 0 2 c1002 32 16 = true := by decide +kernel
theorem verify1002at48 : fitRange 10 0 2 c1002 48 16 = true := by decide +kernel
theorem verify1002at64 : fitRange 10 0 2 c1002 64 16 = true := by decide +kernel
theorem verify1002at80 : fitRange 10 0 2 c1002 80 16 = true := by decide +kernel
theorem verify1002at96 : fitRange 10 0 2 c1002 96 16 = true := by decide +kernel
theorem verify1002at112 : fitRange 10 0 2 c1002 112 16 = true := by decide +kernel
theorem verify1002at128 : fitRange 10 0 2 c1002 128 16 = true := by decide +kernel
theorem verify1002at144 : fitRange 10 0 2 c1002 144 16 = true := by decide +kernel
theorem verify1002at160 : fitRange 10 0 2 c1002 160 16 = true := by decide +kernel
theorem verify1002at176 : fitRange 10 0 2 c1002 176 16 = true := by decide +kernel
theorem verify1002at192 : fitRange 10 0 2 c1002 192 16 = true := by decide +kernel
theorem verify1002at208 : fitRange 10 0 2 c1002 208 16 = true := by decide +kernel
theorem verify1002at224 : fitRange 10 0 2 c1002 224 16 = true := by decide +kernel
theorem verify1002at240 : fitRange 10 0 2 c1002 240 16 = true := by decide +kernel
theorem verify1002at256 : fitRange 10 0 2 c1002 256 16 = true := by decide +kernel
theorem verify1002at272 : fitRange 10 0 2 c1002 272 16 = true := by decide +kernel
theorem verify1002at288 : fitRange 10 0 2 c1002 288 16 = true := by decide +kernel
theorem verify1002at304 : fitRange 10 0 2 c1002 304 12 = true := by decide +kernel

theorem whole1002 : fitRange 10 0 2 c1002 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1002at0 verify1002at16) (fit_append (x:=16) (y:=16) verify1002at32 verify1002at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1002at64 verify1002at80) (fit_append (x:=16) (y:=16) verify1002at96 verify1002at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1002at128 verify1002at144) (fit_append (x:=16) (y:=16) verify1002at160 verify1002at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1002at192 verify1002at208) (fit_append (x:=16) (y:=16) verify1002at224 verify1002at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1002at256 verify1002at272) (fit_append (x:=16) (y:=12) verify1002at288 verify1002at304)))
theorem count1002 : c1002.length = 316 := by decide +kernel

theorem fitted1002 : Fitted 10 0 2 EdenSix.c1002 := by
  have h : central 10 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 10 0 2 h) safe1002 whole1002 count1002 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1002
#print axioms EdenTri.Raw.fitted1002
