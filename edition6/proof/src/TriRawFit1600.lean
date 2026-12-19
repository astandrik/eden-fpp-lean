import TriRawFitBridge
import TriRawVerified
import TriRawAt1600
import S6Raw1600

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1600at0 : fitRange 16 0 0 c1600 0 16 = true := by decide +kernel
theorem verify1600at16 : fitRange 16 0 0 c1600 16 16 = true := by decide +kernel
theorem verify1600at32 : fitRange 16 0 0 c1600 32 16 = true := by decide +kernel
theorem verify1600at48 : fitRange 16 0 0 c1600 48 16 = true := by decide +kernel
theorem verify1600at64 : fitRange 16 0 0 c1600 64 16 = true := by decide +kernel
theorem verify1600at80 : fitRange 16 0 0 c1600 80 16 = true := by decide +kernel
theorem verify1600at96 : fitRange 16 0 0 c1600 96 16 = true := by decide +kernel
theorem verify1600at112 : fitRange 16 0 0 c1600 112 16 = true := by decide +kernel
theorem verify1600at128 : fitRange 16 0 0 c1600 128 16 = true := by decide +kernel
theorem verify1600at144 : fitRange 16 0 0 c1600 144 16 = true := by decide +kernel
theorem verify1600at160 : fitRange 16 0 0 c1600 160 16 = true := by decide +kernel
theorem verify1600at176 : fitRange 16 0 0 c1600 176 16 = true := by decide +kernel
theorem verify1600at192 : fitRange 16 0 0 c1600 192 16 = true := by decide +kernel
theorem verify1600at208 : fitRange 16 0 0 c1600 208 16 = true := by decide +kernel
theorem verify1600at224 : fitRange 16 0 0 c1600 224 16 = true := by decide +kernel
theorem verify1600at240 : fitRange 16 0 0 c1600 240 16 = true := by decide +kernel
theorem verify1600at256 : fitRange 16 0 0 c1600 256 16 = true := by decide +kernel
theorem verify1600at272 : fitRange 16 0 0 c1600 272 16 = true := by decide +kernel
theorem verify1600at288 : fitRange 16 0 0 c1600 288 16 = true := by decide +kernel
theorem verify1600at304 : fitRange 16 0 0 c1600 304 16 = true := by decide +kernel
theorem verify1600at320 : fitRange 16 0 0 c1600 320 16 = true := by decide +kernel
theorem verify1600at336 : fitRange 16 0 0 c1600 336 4 = true := by decide +kernel

theorem whole1600 : fitRange 16 0 0 c1600 0 340 = true :=
  (fit_append (x:=256) (y:=84) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1600at0 verify1600at16) (fit_append (x:=16) (y:=16) verify1600at32 verify1600at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1600at64 verify1600at80) (fit_append (x:=16) (y:=16) verify1600at96 verify1600at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1600at128 verify1600at144) (fit_append (x:=16) (y:=16) verify1600at160 verify1600at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1600at192 verify1600at208) (fit_append (x:=16) (y:=16) verify1600at224 verify1600at240)))) (fit_append (x:=64) (y:=20) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1600at256 verify1600at272) (fit_append (x:=16) (y:=16) verify1600at288 verify1600at304)) (fit_append (x:=16) (y:=4) verify1600at320 verify1600at336)))
theorem count1600 : c1600.length = 340 := by decide +kernel

theorem fitted1600 : Fitted 16 0 0 EdenSix.c1600 := by
  have h : central 16 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 16 0 0 h) safe1600 whole1600 count1600 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1600
#print axioms EdenTri.Raw.fitted1600
