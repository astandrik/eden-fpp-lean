import TriRawFitBridge
import TriRawVerified
import TriRawAt1212
import S6Raw1212

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1212at0 : fitRange 12 1 2 c1212 0 16 = true := by decide +kernel
theorem verify1212at16 : fitRange 12 1 2 c1212 16 16 = true := by decide +kernel
theorem verify1212at32 : fitRange 12 1 2 c1212 32 16 = true := by decide +kernel
theorem verify1212at48 : fitRange 12 1 2 c1212 48 16 = true := by decide +kernel
theorem verify1212at64 : fitRange 12 1 2 c1212 64 16 = true := by decide +kernel
theorem verify1212at80 : fitRange 12 1 2 c1212 80 16 = true := by decide +kernel
theorem verify1212at96 : fitRange 12 1 2 c1212 96 16 = true := by decide +kernel
theorem verify1212at112 : fitRange 12 1 2 c1212 112 16 = true := by decide +kernel
theorem verify1212at128 : fitRange 12 1 2 c1212 128 16 = true := by decide +kernel
theorem verify1212at144 : fitRange 12 1 2 c1212 144 16 = true := by decide +kernel
theorem verify1212at160 : fitRange 12 1 2 c1212 160 16 = true := by decide +kernel
theorem verify1212at176 : fitRange 12 1 2 c1212 176 16 = true := by decide +kernel
theorem verify1212at192 : fitRange 12 1 2 c1212 192 16 = true := by decide +kernel
theorem verify1212at208 : fitRange 12 1 2 c1212 208 16 = true := by decide +kernel
theorem verify1212at224 : fitRange 12 1 2 c1212 224 16 = true := by decide +kernel
theorem verify1212at240 : fitRange 12 1 2 c1212 240 16 = true := by decide +kernel
theorem verify1212at256 : fitRange 12 1 2 c1212 256 16 = true := by decide +kernel
theorem verify1212at272 : fitRange 12 1 2 c1212 272 16 = true := by decide +kernel
theorem verify1212at288 : fitRange 12 1 2 c1212 288 16 = true := by decide +kernel
theorem verify1212at304 : fitRange 12 1 2 c1212 304 16 = true := by decide +kernel
theorem verify1212at320 : fitRange 12 1 2 c1212 320 4 = true := by decide +kernel

theorem whole1212 : fitRange 12 1 2 c1212 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1212at0 verify1212at16) (fit_append (x:=16) (y:=16) verify1212at32 verify1212at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1212at64 verify1212at80) (fit_append (x:=16) (y:=16) verify1212at96 verify1212at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1212at128 verify1212at144) (fit_append (x:=16) (y:=16) verify1212at160 verify1212at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1212at192 verify1212at208) (fit_append (x:=16) (y:=16) verify1212at224 verify1212at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1212at256 verify1212at272) (fit_append (x:=16) (y:=16) verify1212at288 verify1212at304)) verify1212at320))
theorem count1212 : c1212.length = 324 := by decide +kernel

theorem fitted1212 : Fitted 12 1 2 EdenSix.c1212 := by
  have h : central 12 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 12 1 2 h) safe1212 whole1212 count1212 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1212
#print axioms EdenTri.Raw.fitted1212
