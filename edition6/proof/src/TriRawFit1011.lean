import TriRawFitBridge
import TriRawVerified
import TriRawAt1011
import S6Raw1011

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1011at0 : fitRange 10 1 1 c1011 0 16 = true := by decide +kernel
theorem verify1011at16 : fitRange 10 1 1 c1011 16 16 = true := by decide +kernel
theorem verify1011at32 : fitRange 10 1 1 c1011 32 16 = true := by decide +kernel
theorem verify1011at48 : fitRange 10 1 1 c1011 48 16 = true := by decide +kernel
theorem verify1011at64 : fitRange 10 1 1 c1011 64 16 = true := by decide +kernel
theorem verify1011at80 : fitRange 10 1 1 c1011 80 16 = true := by decide +kernel
theorem verify1011at96 : fitRange 10 1 1 c1011 96 16 = true := by decide +kernel
theorem verify1011at112 : fitRange 10 1 1 c1011 112 16 = true := by decide +kernel
theorem verify1011at128 : fitRange 10 1 1 c1011 128 16 = true := by decide +kernel
theorem verify1011at144 : fitRange 10 1 1 c1011 144 16 = true := by decide +kernel
theorem verify1011at160 : fitRange 10 1 1 c1011 160 16 = true := by decide +kernel
theorem verify1011at176 : fitRange 10 1 1 c1011 176 16 = true := by decide +kernel
theorem verify1011at192 : fitRange 10 1 1 c1011 192 16 = true := by decide +kernel
theorem verify1011at208 : fitRange 10 1 1 c1011 208 16 = true := by decide +kernel
theorem verify1011at224 : fitRange 10 1 1 c1011 224 16 = true := by decide +kernel
theorem verify1011at240 : fitRange 10 1 1 c1011 240 16 = true := by decide +kernel
theorem verify1011at256 : fitRange 10 1 1 c1011 256 16 = true := by decide +kernel
theorem verify1011at272 : fitRange 10 1 1 c1011 272 16 = true := by decide +kernel
theorem verify1011at288 : fitRange 10 1 1 c1011 288 16 = true := by decide +kernel
theorem verify1011at304 : fitRange 10 1 1 c1011 304 12 = true := by decide +kernel

theorem whole1011 : fitRange 10 1 1 c1011 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1011at0 verify1011at16) (fit_append (x:=16) (y:=16) verify1011at32 verify1011at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1011at64 verify1011at80) (fit_append (x:=16) (y:=16) verify1011at96 verify1011at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1011at128 verify1011at144) (fit_append (x:=16) (y:=16) verify1011at160 verify1011at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1011at192 verify1011at208) (fit_append (x:=16) (y:=16) verify1011at224 verify1011at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1011at256 verify1011at272) (fit_append (x:=16) (y:=12) verify1011at288 verify1011at304)))
theorem count1011 : c1011.length = 316 := by decide +kernel

theorem fitted1011 : Fitted 10 1 1 EdenSix.c1011 := by
  have h : central 10 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 10 1 1 h) safe1011 whole1011 count1011 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1011
#print axioms EdenTri.Raw.fitted1011
