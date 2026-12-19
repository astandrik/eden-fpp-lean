import TriRawFitBridge
import TriRawVerified
import TriRawAt1602
import S6Raw1602

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1602at0 : fitRange 16 0 2 c1602 0 16 = true := by decide +kernel
theorem verify1602at16 : fitRange 16 0 2 c1602 16 16 = true := by decide +kernel
theorem verify1602at32 : fitRange 16 0 2 c1602 32 16 = true := by decide +kernel
theorem verify1602at48 : fitRange 16 0 2 c1602 48 16 = true := by decide +kernel
theorem verify1602at64 : fitRange 16 0 2 c1602 64 16 = true := by decide +kernel
theorem verify1602at80 : fitRange 16 0 2 c1602 80 16 = true := by decide +kernel
theorem verify1602at96 : fitRange 16 0 2 c1602 96 16 = true := by decide +kernel
theorem verify1602at112 : fitRange 16 0 2 c1602 112 16 = true := by decide +kernel
theorem verify1602at128 : fitRange 16 0 2 c1602 128 16 = true := by decide +kernel
theorem verify1602at144 : fitRange 16 0 2 c1602 144 16 = true := by decide +kernel
theorem verify1602at160 : fitRange 16 0 2 c1602 160 16 = true := by decide +kernel
theorem verify1602at176 : fitRange 16 0 2 c1602 176 16 = true := by decide +kernel
theorem verify1602at192 : fitRange 16 0 2 c1602 192 16 = true := by decide +kernel
theorem verify1602at208 : fitRange 16 0 2 c1602 208 16 = true := by decide +kernel
theorem verify1602at224 : fitRange 16 0 2 c1602 224 16 = true := by decide +kernel
theorem verify1602at240 : fitRange 16 0 2 c1602 240 16 = true := by decide +kernel
theorem verify1602at256 : fitRange 16 0 2 c1602 256 16 = true := by decide +kernel
theorem verify1602at272 : fitRange 16 0 2 c1602 272 16 = true := by decide +kernel
theorem verify1602at288 : fitRange 16 0 2 c1602 288 16 = true := by decide +kernel
theorem verify1602at304 : fitRange 16 0 2 c1602 304 16 = true := by decide +kernel
theorem verify1602at320 : fitRange 16 0 2 c1602 320 16 = true := by decide +kernel
theorem verify1602at336 : fitRange 16 0 2 c1602 336 4 = true := by decide +kernel

theorem whole1602 : fitRange 16 0 2 c1602 0 340 = true :=
  (fit_append (x:=256) (y:=84) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1602at0 verify1602at16) (fit_append (x:=16) (y:=16) verify1602at32 verify1602at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1602at64 verify1602at80) (fit_append (x:=16) (y:=16) verify1602at96 verify1602at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1602at128 verify1602at144) (fit_append (x:=16) (y:=16) verify1602at160 verify1602at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1602at192 verify1602at208) (fit_append (x:=16) (y:=16) verify1602at224 verify1602at240)))) (fit_append (x:=64) (y:=20) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1602at256 verify1602at272) (fit_append (x:=16) (y:=16) verify1602at288 verify1602at304)) (fit_append (x:=16) (y:=4) verify1602at320 verify1602at336)))
theorem count1602 : c1602.length = 340 := by decide +kernel

theorem fitted1602 : Fitted 16 0 2 EdenSix.c1602 := by
  have h : central 16 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 16 0 2 h) safe1602 whole1602 count1602 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1602
#print axioms EdenTri.Raw.fitted1602
