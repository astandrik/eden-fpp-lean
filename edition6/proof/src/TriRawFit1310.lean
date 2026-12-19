import TriRawFitBridge
import TriRawVerified
import TriRawAt1310
import S6Raw1310

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1310at0 : fitRange 13 1 0 c1310 0 16 = true := by decide +kernel
theorem verify1310at16 : fitRange 13 1 0 c1310 16 16 = true := by decide +kernel
theorem verify1310at32 : fitRange 13 1 0 c1310 32 16 = true := by decide +kernel
theorem verify1310at48 : fitRange 13 1 0 c1310 48 16 = true := by decide +kernel
theorem verify1310at64 : fitRange 13 1 0 c1310 64 16 = true := by decide +kernel
theorem verify1310at80 : fitRange 13 1 0 c1310 80 16 = true := by decide +kernel
theorem verify1310at96 : fitRange 13 1 0 c1310 96 16 = true := by decide +kernel
theorem verify1310at112 : fitRange 13 1 0 c1310 112 16 = true := by decide +kernel
theorem verify1310at128 : fitRange 13 1 0 c1310 128 16 = true := by decide +kernel
theorem verify1310at144 : fitRange 13 1 0 c1310 144 16 = true := by decide +kernel
theorem verify1310at160 : fitRange 13 1 0 c1310 160 16 = true := by decide +kernel
theorem verify1310at176 : fitRange 13 1 0 c1310 176 16 = true := by decide +kernel
theorem verify1310at192 : fitRange 13 1 0 c1310 192 16 = true := by decide +kernel
theorem verify1310at208 : fitRange 13 1 0 c1310 208 16 = true := by decide +kernel
theorem verify1310at224 : fitRange 13 1 0 c1310 224 16 = true := by decide +kernel
theorem verify1310at240 : fitRange 13 1 0 c1310 240 16 = true := by decide +kernel
theorem verify1310at256 : fitRange 13 1 0 c1310 256 16 = true := by decide +kernel
theorem verify1310at272 : fitRange 13 1 0 c1310 272 16 = true := by decide +kernel
theorem verify1310at288 : fitRange 13 1 0 c1310 288 16 = true := by decide +kernel
theorem verify1310at304 : fitRange 13 1 0 c1310 304 16 = true := by decide +kernel
theorem verify1310at320 : fitRange 13 1 0 c1310 320 8 = true := by decide +kernel

theorem whole1310 : fitRange 13 1 0 c1310 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1310at0 verify1310at16) (fit_append (x:=16) (y:=16) verify1310at32 verify1310at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1310at64 verify1310at80) (fit_append (x:=16) (y:=16) verify1310at96 verify1310at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1310at128 verify1310at144) (fit_append (x:=16) (y:=16) verify1310at160 verify1310at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1310at192 verify1310at208) (fit_append (x:=16) (y:=16) verify1310at224 verify1310at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1310at256 verify1310at272) (fit_append (x:=16) (y:=16) verify1310at288 verify1310at304)) verify1310at320))
theorem count1310 : c1310.length = 328 := by decide +kernel

theorem fitted1310 : Fitted 13 1 0 EdenSix.c1310 := by
  have h : central 13 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 13 1 0 h) safe1310 whole1310 count1310 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1310
#print axioms EdenTri.Raw.fitted1310
