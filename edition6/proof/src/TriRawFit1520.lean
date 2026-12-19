import TriRawFitBridge
import TriRawVerified
import TriRawAt1520
import S6Raw1520

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1520at0 : fitRange 15 2 0 c1520 0 16 = true := by decide +kernel
theorem verify1520at16 : fitRange 15 2 0 c1520 16 16 = true := by decide +kernel
theorem verify1520at32 : fitRange 15 2 0 c1520 32 16 = true := by decide +kernel
theorem verify1520at48 : fitRange 15 2 0 c1520 48 16 = true := by decide +kernel
theorem verify1520at64 : fitRange 15 2 0 c1520 64 16 = true := by decide +kernel
theorem verify1520at80 : fitRange 15 2 0 c1520 80 16 = true := by decide +kernel
theorem verify1520at96 : fitRange 15 2 0 c1520 96 16 = true := by decide +kernel
theorem verify1520at112 : fitRange 15 2 0 c1520 112 16 = true := by decide +kernel
theorem verify1520at128 : fitRange 15 2 0 c1520 128 16 = true := by decide +kernel
theorem verify1520at144 : fitRange 15 2 0 c1520 144 16 = true := by decide +kernel
theorem verify1520at160 : fitRange 15 2 0 c1520 160 16 = true := by decide +kernel
theorem verify1520at176 : fitRange 15 2 0 c1520 176 16 = true := by decide +kernel
theorem verify1520at192 : fitRange 15 2 0 c1520 192 16 = true := by decide +kernel
theorem verify1520at208 : fitRange 15 2 0 c1520 208 16 = true := by decide +kernel
theorem verify1520at224 : fitRange 15 2 0 c1520 224 16 = true := by decide +kernel
theorem verify1520at240 : fitRange 15 2 0 c1520 240 16 = true := by decide +kernel
theorem verify1520at256 : fitRange 15 2 0 c1520 256 16 = true := by decide +kernel
theorem verify1520at272 : fitRange 15 2 0 c1520 272 16 = true := by decide +kernel
theorem verify1520at288 : fitRange 15 2 0 c1520 288 16 = true := by decide +kernel
theorem verify1520at304 : fitRange 15 2 0 c1520 304 16 = true := by decide +kernel
theorem verify1520at320 : fitRange 15 2 0 c1520 320 16 = true := by decide +kernel

theorem whole1520 : fitRange 15 2 0 c1520 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1520at0 verify1520at16) (fit_append (x:=16) (y:=16) verify1520at32 verify1520at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1520at64 verify1520at80) (fit_append (x:=16) (y:=16) verify1520at96 verify1520at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1520at128 verify1520at144) (fit_append (x:=16) (y:=16) verify1520at160 verify1520at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1520at192 verify1520at208) (fit_append (x:=16) (y:=16) verify1520at224 verify1520at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1520at256 verify1520at272) (fit_append (x:=16) (y:=16) verify1520at288 verify1520at304)) verify1520at320))
theorem count1520 : c1520.length = 336 := by decide +kernel

theorem fitted1520 : Fitted 15 2 0 EdenSix.c1520 := by
  have h : central 15 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 15 2 0 h) safe1520 whole1520 count1520 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1520
#print axioms EdenTri.Raw.fitted1520
