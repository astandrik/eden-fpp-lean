import TriRawFitBridge
import TriRawVerified
import TriRawAt1000
import S6Raw1000

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1000at0 : fitRange 10 0 0 c1000 0 16 = true := by decide +kernel
theorem verify1000at16 : fitRange 10 0 0 c1000 16 16 = true := by decide +kernel
theorem verify1000at32 : fitRange 10 0 0 c1000 32 16 = true := by decide +kernel
theorem verify1000at48 : fitRange 10 0 0 c1000 48 16 = true := by decide +kernel
theorem verify1000at64 : fitRange 10 0 0 c1000 64 16 = true := by decide +kernel
theorem verify1000at80 : fitRange 10 0 0 c1000 80 16 = true := by decide +kernel
theorem verify1000at96 : fitRange 10 0 0 c1000 96 16 = true := by decide +kernel
theorem verify1000at112 : fitRange 10 0 0 c1000 112 16 = true := by decide +kernel
theorem verify1000at128 : fitRange 10 0 0 c1000 128 16 = true := by decide +kernel
theorem verify1000at144 : fitRange 10 0 0 c1000 144 16 = true := by decide +kernel
theorem verify1000at160 : fitRange 10 0 0 c1000 160 16 = true := by decide +kernel
theorem verify1000at176 : fitRange 10 0 0 c1000 176 16 = true := by decide +kernel
theorem verify1000at192 : fitRange 10 0 0 c1000 192 16 = true := by decide +kernel
theorem verify1000at208 : fitRange 10 0 0 c1000 208 16 = true := by decide +kernel
theorem verify1000at224 : fitRange 10 0 0 c1000 224 16 = true := by decide +kernel
theorem verify1000at240 : fitRange 10 0 0 c1000 240 16 = true := by decide +kernel
theorem verify1000at256 : fitRange 10 0 0 c1000 256 16 = true := by decide +kernel
theorem verify1000at272 : fitRange 10 0 0 c1000 272 16 = true := by decide +kernel
theorem verify1000at288 : fitRange 10 0 0 c1000 288 16 = true := by decide +kernel
theorem verify1000at304 : fitRange 10 0 0 c1000 304 12 = true := by decide +kernel

theorem whole1000 : fitRange 10 0 0 c1000 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1000at0 verify1000at16) (fit_append (x:=16) (y:=16) verify1000at32 verify1000at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1000at64 verify1000at80) (fit_append (x:=16) (y:=16) verify1000at96 verify1000at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1000at128 verify1000at144) (fit_append (x:=16) (y:=16) verify1000at160 verify1000at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1000at192 verify1000at208) (fit_append (x:=16) (y:=16) verify1000at224 verify1000at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1000at256 verify1000at272) (fit_append (x:=16) (y:=12) verify1000at288 verify1000at304)))
theorem count1000 : c1000.length = 316 := by decide +kernel

theorem fitted1000 : Fitted 10 0 0 EdenSix.c1000 := by
  have h : central 10 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 10 0 0 h) safe1000 whole1000 count1000 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1000
#print axioms EdenTri.Raw.fitted1000
