import TriRawFitBridge
import TriRawVerified
import TriRawAt1502
import S6Raw1502

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1502at0 : fitRange 15 0 2 c1502 0 16 = true := by decide +kernel
theorem verify1502at16 : fitRange 15 0 2 c1502 16 16 = true := by decide +kernel
theorem verify1502at32 : fitRange 15 0 2 c1502 32 16 = true := by decide +kernel
theorem verify1502at48 : fitRange 15 0 2 c1502 48 16 = true := by decide +kernel
theorem verify1502at64 : fitRange 15 0 2 c1502 64 16 = true := by decide +kernel
theorem verify1502at80 : fitRange 15 0 2 c1502 80 16 = true := by decide +kernel
theorem verify1502at96 : fitRange 15 0 2 c1502 96 16 = true := by decide +kernel
theorem verify1502at112 : fitRange 15 0 2 c1502 112 16 = true := by decide +kernel
theorem verify1502at128 : fitRange 15 0 2 c1502 128 16 = true := by decide +kernel
theorem verify1502at144 : fitRange 15 0 2 c1502 144 16 = true := by decide +kernel
theorem verify1502at160 : fitRange 15 0 2 c1502 160 16 = true := by decide +kernel
theorem verify1502at176 : fitRange 15 0 2 c1502 176 16 = true := by decide +kernel
theorem verify1502at192 : fitRange 15 0 2 c1502 192 16 = true := by decide +kernel
theorem verify1502at208 : fitRange 15 0 2 c1502 208 16 = true := by decide +kernel
theorem verify1502at224 : fitRange 15 0 2 c1502 224 16 = true := by decide +kernel
theorem verify1502at240 : fitRange 15 0 2 c1502 240 16 = true := by decide +kernel
theorem verify1502at256 : fitRange 15 0 2 c1502 256 16 = true := by decide +kernel
theorem verify1502at272 : fitRange 15 0 2 c1502 272 16 = true := by decide +kernel
theorem verify1502at288 : fitRange 15 0 2 c1502 288 16 = true := by decide +kernel
theorem verify1502at304 : fitRange 15 0 2 c1502 304 16 = true := by decide +kernel
theorem verify1502at320 : fitRange 15 0 2 c1502 320 16 = true := by decide +kernel

theorem whole1502 : fitRange 15 0 2 c1502 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1502at0 verify1502at16) (fit_append (x:=16) (y:=16) verify1502at32 verify1502at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1502at64 verify1502at80) (fit_append (x:=16) (y:=16) verify1502at96 verify1502at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1502at128 verify1502at144) (fit_append (x:=16) (y:=16) verify1502at160 verify1502at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1502at192 verify1502at208) (fit_append (x:=16) (y:=16) verify1502at224 verify1502at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1502at256 verify1502at272) (fit_append (x:=16) (y:=16) verify1502at288 verify1502at304)) verify1502at320))
theorem count1502 : c1502.length = 336 := by decide +kernel

theorem fitted1502 : Fitted 15 0 2 EdenSix.c1502 := by
  have h : central 15 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 15 0 2 h) safe1502 whole1502 count1502 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1502
#print axioms EdenTri.Raw.fitted1502
