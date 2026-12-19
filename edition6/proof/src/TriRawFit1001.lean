import TriRawFitBridge
import TriRawVerified
import TriRawAt1001
import S6Raw1001

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1001at0 : fitRange 10 0 1 c1001 0 16 = true := by decide +kernel
theorem verify1001at16 : fitRange 10 0 1 c1001 16 16 = true := by decide +kernel
theorem verify1001at32 : fitRange 10 0 1 c1001 32 16 = true := by decide +kernel
theorem verify1001at48 : fitRange 10 0 1 c1001 48 16 = true := by decide +kernel
theorem verify1001at64 : fitRange 10 0 1 c1001 64 16 = true := by decide +kernel
theorem verify1001at80 : fitRange 10 0 1 c1001 80 16 = true := by decide +kernel
theorem verify1001at96 : fitRange 10 0 1 c1001 96 16 = true := by decide +kernel
theorem verify1001at112 : fitRange 10 0 1 c1001 112 16 = true := by decide +kernel
theorem verify1001at128 : fitRange 10 0 1 c1001 128 16 = true := by decide +kernel
theorem verify1001at144 : fitRange 10 0 1 c1001 144 16 = true := by decide +kernel
theorem verify1001at160 : fitRange 10 0 1 c1001 160 16 = true := by decide +kernel
theorem verify1001at176 : fitRange 10 0 1 c1001 176 16 = true := by decide +kernel
theorem verify1001at192 : fitRange 10 0 1 c1001 192 16 = true := by decide +kernel
theorem verify1001at208 : fitRange 10 0 1 c1001 208 16 = true := by decide +kernel
theorem verify1001at224 : fitRange 10 0 1 c1001 224 16 = true := by decide +kernel
theorem verify1001at240 : fitRange 10 0 1 c1001 240 16 = true := by decide +kernel
theorem verify1001at256 : fitRange 10 0 1 c1001 256 16 = true := by decide +kernel
theorem verify1001at272 : fitRange 10 0 1 c1001 272 16 = true := by decide +kernel
theorem verify1001at288 : fitRange 10 0 1 c1001 288 16 = true := by decide +kernel
theorem verify1001at304 : fitRange 10 0 1 c1001 304 12 = true := by decide +kernel

theorem whole1001 : fitRange 10 0 1 c1001 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1001at0 verify1001at16) (fit_append (x:=16) (y:=16) verify1001at32 verify1001at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1001at64 verify1001at80) (fit_append (x:=16) (y:=16) verify1001at96 verify1001at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1001at128 verify1001at144) (fit_append (x:=16) (y:=16) verify1001at160 verify1001at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1001at192 verify1001at208) (fit_append (x:=16) (y:=16) verify1001at224 verify1001at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1001at256 verify1001at272) (fit_append (x:=16) (y:=12) verify1001at288 verify1001at304)))
theorem count1001 : c1001.length = 316 := by decide +kernel

theorem fitted1001 : Fitted 10 0 1 EdenSix.c1001 := by
  have h : central 10 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 10 0 1 h) safe1001 whole1001 count1001 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1001
#print axioms EdenTri.Raw.fitted1001
