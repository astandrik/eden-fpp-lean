import TriRawFitBridge
import TriRawVerified
import TriRawAt1302
import S6Raw1302

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1302at0 : fitRange 13 0 2 c1302 0 16 = true := by decide +kernel
theorem verify1302at16 : fitRange 13 0 2 c1302 16 16 = true := by decide +kernel
theorem verify1302at32 : fitRange 13 0 2 c1302 32 16 = true := by decide +kernel
theorem verify1302at48 : fitRange 13 0 2 c1302 48 16 = true := by decide +kernel
theorem verify1302at64 : fitRange 13 0 2 c1302 64 16 = true := by decide +kernel
theorem verify1302at80 : fitRange 13 0 2 c1302 80 16 = true := by decide +kernel
theorem verify1302at96 : fitRange 13 0 2 c1302 96 16 = true := by decide +kernel
theorem verify1302at112 : fitRange 13 0 2 c1302 112 16 = true := by decide +kernel
theorem verify1302at128 : fitRange 13 0 2 c1302 128 16 = true := by decide +kernel
theorem verify1302at144 : fitRange 13 0 2 c1302 144 16 = true := by decide +kernel
theorem verify1302at160 : fitRange 13 0 2 c1302 160 16 = true := by decide +kernel
theorem verify1302at176 : fitRange 13 0 2 c1302 176 16 = true := by decide +kernel
theorem verify1302at192 : fitRange 13 0 2 c1302 192 16 = true := by decide +kernel
theorem verify1302at208 : fitRange 13 0 2 c1302 208 16 = true := by decide +kernel
theorem verify1302at224 : fitRange 13 0 2 c1302 224 16 = true := by decide +kernel
theorem verify1302at240 : fitRange 13 0 2 c1302 240 16 = true := by decide +kernel
theorem verify1302at256 : fitRange 13 0 2 c1302 256 16 = true := by decide +kernel
theorem verify1302at272 : fitRange 13 0 2 c1302 272 16 = true := by decide +kernel
theorem verify1302at288 : fitRange 13 0 2 c1302 288 16 = true := by decide +kernel
theorem verify1302at304 : fitRange 13 0 2 c1302 304 16 = true := by decide +kernel
theorem verify1302at320 : fitRange 13 0 2 c1302 320 8 = true := by decide +kernel

theorem whole1302 : fitRange 13 0 2 c1302 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1302at0 verify1302at16) (fit_append (x:=16) (y:=16) verify1302at32 verify1302at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1302at64 verify1302at80) (fit_append (x:=16) (y:=16) verify1302at96 verify1302at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1302at128 verify1302at144) (fit_append (x:=16) (y:=16) verify1302at160 verify1302at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1302at192 verify1302at208) (fit_append (x:=16) (y:=16) verify1302at224 verify1302at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1302at256 verify1302at272) (fit_append (x:=16) (y:=16) verify1302at288 verify1302at304)) verify1302at320))
theorem count1302 : c1302.length = 328 := by decide +kernel

theorem fitted1302 : Fitted 13 0 2 EdenSix.c1302 := by
  have h : central 13 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 13 0 2 h) safe1302 whole1302 count1302 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1302
#print axioms EdenTri.Raw.fitted1302
