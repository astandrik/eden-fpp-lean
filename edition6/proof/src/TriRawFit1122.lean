import TriRawFitBridge
import TriRawVerified
import TriRawAt1122
import S6Raw1122

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1122at0 : fitRange 11 2 2 c1122 0 16 = true := by decide +kernel
theorem verify1122at16 : fitRange 11 2 2 c1122 16 16 = true := by decide +kernel
theorem verify1122at32 : fitRange 11 2 2 c1122 32 16 = true := by decide +kernel
theorem verify1122at48 : fitRange 11 2 2 c1122 48 16 = true := by decide +kernel
theorem verify1122at64 : fitRange 11 2 2 c1122 64 16 = true := by decide +kernel
theorem verify1122at80 : fitRange 11 2 2 c1122 80 16 = true := by decide +kernel
theorem verify1122at96 : fitRange 11 2 2 c1122 96 16 = true := by decide +kernel
theorem verify1122at112 : fitRange 11 2 2 c1122 112 16 = true := by decide +kernel
theorem verify1122at128 : fitRange 11 2 2 c1122 128 16 = true := by decide +kernel
theorem verify1122at144 : fitRange 11 2 2 c1122 144 16 = true := by decide +kernel
theorem verify1122at160 : fitRange 11 2 2 c1122 160 16 = true := by decide +kernel
theorem verify1122at176 : fitRange 11 2 2 c1122 176 16 = true := by decide +kernel
theorem verify1122at192 : fitRange 11 2 2 c1122 192 16 = true := by decide +kernel
theorem verify1122at208 : fitRange 11 2 2 c1122 208 16 = true := by decide +kernel
theorem verify1122at224 : fitRange 11 2 2 c1122 224 16 = true := by decide +kernel
theorem verify1122at240 : fitRange 11 2 2 c1122 240 16 = true := by decide +kernel
theorem verify1122at256 : fitRange 11 2 2 c1122 256 16 = true := by decide +kernel
theorem verify1122at272 : fitRange 11 2 2 c1122 272 16 = true := by decide +kernel
theorem verify1122at288 : fitRange 11 2 2 c1122 288 16 = true := by decide +kernel
theorem verify1122at304 : fitRange 11 2 2 c1122 304 16 = true := by decide +kernel

theorem whole1122 : fitRange 11 2 2 c1122 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1122at0 verify1122at16) (fit_append (x:=16) (y:=16) verify1122at32 verify1122at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1122at64 verify1122at80) (fit_append (x:=16) (y:=16) verify1122at96 verify1122at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1122at128 verify1122at144) (fit_append (x:=16) (y:=16) verify1122at160 verify1122at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1122at192 verify1122at208) (fit_append (x:=16) (y:=16) verify1122at224 verify1122at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1122at256 verify1122at272) (fit_append (x:=16) (y:=16) verify1122at288 verify1122at304)))
theorem count1122 : c1122.length = 320 := by decide +kernel

theorem fitted1122 : Fitted 11 2 2 EdenSix.c1122 := by
  have h : central 11 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 11 2 2 h) safe1122 whole1122 count1122 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1122
#print axioms EdenTri.Raw.fitted1122
