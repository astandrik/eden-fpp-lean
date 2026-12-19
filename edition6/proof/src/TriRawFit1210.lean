import TriRawFitBridge
import TriRawVerified
import TriRawAt1210
import S6Raw1210

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1210at0 : fitRange 12 1 0 c1210 0 16 = true := by decide +kernel
theorem verify1210at16 : fitRange 12 1 0 c1210 16 16 = true := by decide +kernel
theorem verify1210at32 : fitRange 12 1 0 c1210 32 16 = true := by decide +kernel
theorem verify1210at48 : fitRange 12 1 0 c1210 48 16 = true := by decide +kernel
theorem verify1210at64 : fitRange 12 1 0 c1210 64 16 = true := by decide +kernel
theorem verify1210at80 : fitRange 12 1 0 c1210 80 16 = true := by decide +kernel
theorem verify1210at96 : fitRange 12 1 0 c1210 96 16 = true := by decide +kernel
theorem verify1210at112 : fitRange 12 1 0 c1210 112 16 = true := by decide +kernel
theorem verify1210at128 : fitRange 12 1 0 c1210 128 16 = true := by decide +kernel
theorem verify1210at144 : fitRange 12 1 0 c1210 144 16 = true := by decide +kernel
theorem verify1210at160 : fitRange 12 1 0 c1210 160 16 = true := by decide +kernel
theorem verify1210at176 : fitRange 12 1 0 c1210 176 16 = true := by decide +kernel
theorem verify1210at192 : fitRange 12 1 0 c1210 192 16 = true := by decide +kernel
theorem verify1210at208 : fitRange 12 1 0 c1210 208 16 = true := by decide +kernel
theorem verify1210at224 : fitRange 12 1 0 c1210 224 16 = true := by decide +kernel
theorem verify1210at240 : fitRange 12 1 0 c1210 240 16 = true := by decide +kernel
theorem verify1210at256 : fitRange 12 1 0 c1210 256 16 = true := by decide +kernel
theorem verify1210at272 : fitRange 12 1 0 c1210 272 16 = true := by decide +kernel
theorem verify1210at288 : fitRange 12 1 0 c1210 288 16 = true := by decide +kernel
theorem verify1210at304 : fitRange 12 1 0 c1210 304 16 = true := by decide +kernel
theorem verify1210at320 : fitRange 12 1 0 c1210 320 4 = true := by decide +kernel

theorem whole1210 : fitRange 12 1 0 c1210 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1210at0 verify1210at16) (fit_append (x:=16) (y:=16) verify1210at32 verify1210at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1210at64 verify1210at80) (fit_append (x:=16) (y:=16) verify1210at96 verify1210at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1210at128 verify1210at144) (fit_append (x:=16) (y:=16) verify1210at160 verify1210at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1210at192 verify1210at208) (fit_append (x:=16) (y:=16) verify1210at224 verify1210at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1210at256 verify1210at272) (fit_append (x:=16) (y:=16) verify1210at288 verify1210at304)) verify1210at320))
theorem count1210 : c1210.length = 324 := by decide +kernel

theorem fitted1210 : Fitted 12 1 0 EdenSix.c1210 := by
  have h : central 12 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 12 1 0 h) safe1210 whole1210 count1210 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1210
#print axioms EdenTri.Raw.fitted1210
