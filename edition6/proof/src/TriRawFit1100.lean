import TriRawFitBridge
import TriRawVerified
import TriRawAt1100
import S6Raw1100

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1100at0 : fitRange 11 0 0 c1100 0 16 = true := by decide +kernel
theorem verify1100at16 : fitRange 11 0 0 c1100 16 16 = true := by decide +kernel
theorem verify1100at32 : fitRange 11 0 0 c1100 32 16 = true := by decide +kernel
theorem verify1100at48 : fitRange 11 0 0 c1100 48 16 = true := by decide +kernel
theorem verify1100at64 : fitRange 11 0 0 c1100 64 16 = true := by decide +kernel
theorem verify1100at80 : fitRange 11 0 0 c1100 80 16 = true := by decide +kernel
theorem verify1100at96 : fitRange 11 0 0 c1100 96 16 = true := by decide +kernel
theorem verify1100at112 : fitRange 11 0 0 c1100 112 16 = true := by decide +kernel
theorem verify1100at128 : fitRange 11 0 0 c1100 128 16 = true := by decide +kernel
theorem verify1100at144 : fitRange 11 0 0 c1100 144 16 = true := by decide +kernel
theorem verify1100at160 : fitRange 11 0 0 c1100 160 16 = true := by decide +kernel
theorem verify1100at176 : fitRange 11 0 0 c1100 176 16 = true := by decide +kernel
theorem verify1100at192 : fitRange 11 0 0 c1100 192 16 = true := by decide +kernel
theorem verify1100at208 : fitRange 11 0 0 c1100 208 16 = true := by decide +kernel
theorem verify1100at224 : fitRange 11 0 0 c1100 224 16 = true := by decide +kernel
theorem verify1100at240 : fitRange 11 0 0 c1100 240 16 = true := by decide +kernel
theorem verify1100at256 : fitRange 11 0 0 c1100 256 16 = true := by decide +kernel
theorem verify1100at272 : fitRange 11 0 0 c1100 272 16 = true := by decide +kernel
theorem verify1100at288 : fitRange 11 0 0 c1100 288 16 = true := by decide +kernel
theorem verify1100at304 : fitRange 11 0 0 c1100 304 16 = true := by decide +kernel

theorem whole1100 : fitRange 11 0 0 c1100 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1100at0 verify1100at16) (fit_append (x:=16) (y:=16) verify1100at32 verify1100at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1100at64 verify1100at80) (fit_append (x:=16) (y:=16) verify1100at96 verify1100at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1100at128 verify1100at144) (fit_append (x:=16) (y:=16) verify1100at160 verify1100at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1100at192 verify1100at208) (fit_append (x:=16) (y:=16) verify1100at224 verify1100at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1100at256 verify1100at272) (fit_append (x:=16) (y:=16) verify1100at288 verify1100at304)))
theorem count1100 : c1100.length = 320 := by decide +kernel

theorem fitted1100 : Fitted 11 0 0 EdenSix.c1100 := by
  have h : central 11 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 11 0 0 h) safe1100 whole1100 count1100 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1100
#print axioms EdenTri.Raw.fitted1100
