import TriRawFitBridge
import TriRawVerified
import TriRawAt1222
import S6Raw1222

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1222at0 : fitRange 12 2 2 c1222 0 16 = true := by decide +kernel
theorem verify1222at16 : fitRange 12 2 2 c1222 16 16 = true := by decide +kernel
theorem verify1222at32 : fitRange 12 2 2 c1222 32 16 = true := by decide +kernel
theorem verify1222at48 : fitRange 12 2 2 c1222 48 16 = true := by decide +kernel
theorem verify1222at64 : fitRange 12 2 2 c1222 64 16 = true := by decide +kernel
theorem verify1222at80 : fitRange 12 2 2 c1222 80 16 = true := by decide +kernel
theorem verify1222at96 : fitRange 12 2 2 c1222 96 16 = true := by decide +kernel
theorem verify1222at112 : fitRange 12 2 2 c1222 112 16 = true := by decide +kernel
theorem verify1222at128 : fitRange 12 2 2 c1222 128 16 = true := by decide +kernel
theorem verify1222at144 : fitRange 12 2 2 c1222 144 16 = true := by decide +kernel
theorem verify1222at160 : fitRange 12 2 2 c1222 160 16 = true := by decide +kernel
theorem verify1222at176 : fitRange 12 2 2 c1222 176 16 = true := by decide +kernel
theorem verify1222at192 : fitRange 12 2 2 c1222 192 16 = true := by decide +kernel
theorem verify1222at208 : fitRange 12 2 2 c1222 208 16 = true := by decide +kernel
theorem verify1222at224 : fitRange 12 2 2 c1222 224 16 = true := by decide +kernel
theorem verify1222at240 : fitRange 12 2 2 c1222 240 16 = true := by decide +kernel
theorem verify1222at256 : fitRange 12 2 2 c1222 256 16 = true := by decide +kernel
theorem verify1222at272 : fitRange 12 2 2 c1222 272 16 = true := by decide +kernel
theorem verify1222at288 : fitRange 12 2 2 c1222 288 16 = true := by decide +kernel
theorem verify1222at304 : fitRange 12 2 2 c1222 304 16 = true := by decide +kernel
theorem verify1222at320 : fitRange 12 2 2 c1222 320 4 = true := by decide +kernel

theorem whole1222 : fitRange 12 2 2 c1222 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1222at0 verify1222at16) (fit_append (x:=16) (y:=16) verify1222at32 verify1222at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1222at64 verify1222at80) (fit_append (x:=16) (y:=16) verify1222at96 verify1222at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1222at128 verify1222at144) (fit_append (x:=16) (y:=16) verify1222at160 verify1222at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1222at192 verify1222at208) (fit_append (x:=16) (y:=16) verify1222at224 verify1222at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1222at256 verify1222at272) (fit_append (x:=16) (y:=16) verify1222at288 verify1222at304)) verify1222at320))
theorem count1222 : c1222.length = 324 := by decide +kernel

theorem fitted1222 : Fitted 12 2 2 EdenSix.c1222 := by
  have h : central 12 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 12 2 2 h) safe1222 whole1222 count1222 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1222
#print axioms EdenTri.Raw.fitted1222
