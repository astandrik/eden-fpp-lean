import TriRawFitBridge
import TriRawVerified
import TriRawAt1012
import S6Raw1012

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1012at0 : fitRange 10 1 2 c1012 0 16 = true := by decide +kernel
theorem verify1012at16 : fitRange 10 1 2 c1012 16 16 = true := by decide +kernel
theorem verify1012at32 : fitRange 10 1 2 c1012 32 16 = true := by decide +kernel
theorem verify1012at48 : fitRange 10 1 2 c1012 48 16 = true := by decide +kernel
theorem verify1012at64 : fitRange 10 1 2 c1012 64 16 = true := by decide +kernel
theorem verify1012at80 : fitRange 10 1 2 c1012 80 16 = true := by decide +kernel
theorem verify1012at96 : fitRange 10 1 2 c1012 96 16 = true := by decide +kernel
theorem verify1012at112 : fitRange 10 1 2 c1012 112 16 = true := by decide +kernel
theorem verify1012at128 : fitRange 10 1 2 c1012 128 16 = true := by decide +kernel
theorem verify1012at144 : fitRange 10 1 2 c1012 144 16 = true := by decide +kernel
theorem verify1012at160 : fitRange 10 1 2 c1012 160 16 = true := by decide +kernel
theorem verify1012at176 : fitRange 10 1 2 c1012 176 16 = true := by decide +kernel
theorem verify1012at192 : fitRange 10 1 2 c1012 192 16 = true := by decide +kernel
theorem verify1012at208 : fitRange 10 1 2 c1012 208 16 = true := by decide +kernel
theorem verify1012at224 : fitRange 10 1 2 c1012 224 16 = true := by decide +kernel
theorem verify1012at240 : fitRange 10 1 2 c1012 240 16 = true := by decide +kernel
theorem verify1012at256 : fitRange 10 1 2 c1012 256 16 = true := by decide +kernel
theorem verify1012at272 : fitRange 10 1 2 c1012 272 16 = true := by decide +kernel
theorem verify1012at288 : fitRange 10 1 2 c1012 288 16 = true := by decide +kernel
theorem verify1012at304 : fitRange 10 1 2 c1012 304 12 = true := by decide +kernel

theorem whole1012 : fitRange 10 1 2 c1012 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1012at0 verify1012at16) (fit_append (x:=16) (y:=16) verify1012at32 verify1012at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1012at64 verify1012at80) (fit_append (x:=16) (y:=16) verify1012at96 verify1012at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1012at128 verify1012at144) (fit_append (x:=16) (y:=16) verify1012at160 verify1012at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1012at192 verify1012at208) (fit_append (x:=16) (y:=16) verify1012at224 verify1012at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1012at256 verify1012at272) (fit_append (x:=16) (y:=12) verify1012at288 verify1012at304)))
theorem count1012 : c1012.length = 316 := by decide +kernel

theorem fitted1012 : Fitted 10 1 2 EdenSix.c1012 := by
  have h : central 10 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 10 1 2 h) safe1012 whole1012 count1012 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1012
#print axioms EdenTri.Raw.fitted1012
