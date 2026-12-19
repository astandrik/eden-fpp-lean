import TriRawFitBridge
import TriRawVerified
import TriRawAt1112
import S6Raw1112

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1112at0 : fitRange 11 1 2 c1112 0 16 = true := by decide +kernel
theorem verify1112at16 : fitRange 11 1 2 c1112 16 16 = true := by decide +kernel
theorem verify1112at32 : fitRange 11 1 2 c1112 32 16 = true := by decide +kernel
theorem verify1112at48 : fitRange 11 1 2 c1112 48 16 = true := by decide +kernel
theorem verify1112at64 : fitRange 11 1 2 c1112 64 16 = true := by decide +kernel
theorem verify1112at80 : fitRange 11 1 2 c1112 80 16 = true := by decide +kernel
theorem verify1112at96 : fitRange 11 1 2 c1112 96 16 = true := by decide +kernel
theorem verify1112at112 : fitRange 11 1 2 c1112 112 16 = true := by decide +kernel
theorem verify1112at128 : fitRange 11 1 2 c1112 128 16 = true := by decide +kernel
theorem verify1112at144 : fitRange 11 1 2 c1112 144 16 = true := by decide +kernel
theorem verify1112at160 : fitRange 11 1 2 c1112 160 16 = true := by decide +kernel
theorem verify1112at176 : fitRange 11 1 2 c1112 176 16 = true := by decide +kernel
theorem verify1112at192 : fitRange 11 1 2 c1112 192 16 = true := by decide +kernel
theorem verify1112at208 : fitRange 11 1 2 c1112 208 16 = true := by decide +kernel
theorem verify1112at224 : fitRange 11 1 2 c1112 224 16 = true := by decide +kernel
theorem verify1112at240 : fitRange 11 1 2 c1112 240 16 = true := by decide +kernel
theorem verify1112at256 : fitRange 11 1 2 c1112 256 16 = true := by decide +kernel
theorem verify1112at272 : fitRange 11 1 2 c1112 272 16 = true := by decide +kernel
theorem verify1112at288 : fitRange 11 1 2 c1112 288 16 = true := by decide +kernel
theorem verify1112at304 : fitRange 11 1 2 c1112 304 16 = true := by decide +kernel

theorem whole1112 : fitRange 11 1 2 c1112 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1112at0 verify1112at16) (fit_append (x:=16) (y:=16) verify1112at32 verify1112at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1112at64 verify1112at80) (fit_append (x:=16) (y:=16) verify1112at96 verify1112at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1112at128 verify1112at144) (fit_append (x:=16) (y:=16) verify1112at160 verify1112at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1112at192 verify1112at208) (fit_append (x:=16) (y:=16) verify1112at224 verify1112at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1112at256 verify1112at272) (fit_append (x:=16) (y:=16) verify1112at288 verify1112at304)))
theorem count1112 : c1112.length = 320 := by decide +kernel

theorem fitted1112 : Fitted 11 1 2 EdenSix.c1112 := by
  have h : central 11 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 11 1 2 h) safe1112 whole1112 count1112 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1112
#print axioms EdenTri.Raw.fitted1112
