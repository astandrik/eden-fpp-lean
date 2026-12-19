import TriRawFitBridge
import TriRawVerified
import TriRawAt1200
import S6Raw1200

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1200at0 : fitRange 12 0 0 c1200 0 16 = true := by decide +kernel
theorem verify1200at16 : fitRange 12 0 0 c1200 16 16 = true := by decide +kernel
theorem verify1200at32 : fitRange 12 0 0 c1200 32 16 = true := by decide +kernel
theorem verify1200at48 : fitRange 12 0 0 c1200 48 16 = true := by decide +kernel
theorem verify1200at64 : fitRange 12 0 0 c1200 64 16 = true := by decide +kernel
theorem verify1200at80 : fitRange 12 0 0 c1200 80 16 = true := by decide +kernel
theorem verify1200at96 : fitRange 12 0 0 c1200 96 16 = true := by decide +kernel
theorem verify1200at112 : fitRange 12 0 0 c1200 112 16 = true := by decide +kernel
theorem verify1200at128 : fitRange 12 0 0 c1200 128 16 = true := by decide +kernel
theorem verify1200at144 : fitRange 12 0 0 c1200 144 16 = true := by decide +kernel
theorem verify1200at160 : fitRange 12 0 0 c1200 160 16 = true := by decide +kernel
theorem verify1200at176 : fitRange 12 0 0 c1200 176 16 = true := by decide +kernel
theorem verify1200at192 : fitRange 12 0 0 c1200 192 16 = true := by decide +kernel
theorem verify1200at208 : fitRange 12 0 0 c1200 208 16 = true := by decide +kernel
theorem verify1200at224 : fitRange 12 0 0 c1200 224 16 = true := by decide +kernel
theorem verify1200at240 : fitRange 12 0 0 c1200 240 16 = true := by decide +kernel
theorem verify1200at256 : fitRange 12 0 0 c1200 256 16 = true := by decide +kernel
theorem verify1200at272 : fitRange 12 0 0 c1200 272 16 = true := by decide +kernel
theorem verify1200at288 : fitRange 12 0 0 c1200 288 16 = true := by decide +kernel
theorem verify1200at304 : fitRange 12 0 0 c1200 304 16 = true := by decide +kernel
theorem verify1200at320 : fitRange 12 0 0 c1200 320 4 = true := by decide +kernel

theorem whole1200 : fitRange 12 0 0 c1200 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1200at0 verify1200at16) (fit_append (x:=16) (y:=16) verify1200at32 verify1200at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1200at64 verify1200at80) (fit_append (x:=16) (y:=16) verify1200at96 verify1200at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1200at128 verify1200at144) (fit_append (x:=16) (y:=16) verify1200at160 verify1200at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1200at192 verify1200at208) (fit_append (x:=16) (y:=16) verify1200at224 verify1200at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1200at256 verify1200at272) (fit_append (x:=16) (y:=16) verify1200at288 verify1200at304)) verify1200at320))
theorem count1200 : c1200.length = 324 := by decide +kernel

theorem fitted1200 : Fitted 12 0 0 EdenSix.c1200 := by
  have h : central 12 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 12 0 0 h) safe1200 whole1200 count1200 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1200
#print axioms EdenTri.Raw.fitted1200
