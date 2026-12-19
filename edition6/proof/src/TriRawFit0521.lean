import TriRawFitBridge
import TriRawVerified
import TriRawAt0521
import S6Raw0521

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0521at0 : fitRange 5 2 1 c0521 0 16 = true := by decide +kernel
theorem verify0521at16 : fitRange 5 2 1 c0521 16 16 = true := by decide +kernel
theorem verify0521at32 : fitRange 5 2 1 c0521 32 16 = true := by decide +kernel
theorem verify0521at48 : fitRange 5 2 1 c0521 48 16 = true := by decide +kernel
theorem verify0521at64 : fitRange 5 2 1 c0521 64 16 = true := by decide +kernel
theorem verify0521at80 : fitRange 5 2 1 c0521 80 16 = true := by decide +kernel
theorem verify0521at96 : fitRange 5 2 1 c0521 96 16 = true := by decide +kernel
theorem verify0521at112 : fitRange 5 2 1 c0521 112 16 = true := by decide +kernel
theorem verify0521at128 : fitRange 5 2 1 c0521 128 16 = true := by decide +kernel
theorem verify0521at144 : fitRange 5 2 1 c0521 144 16 = true := by decide +kernel
theorem verify0521at160 : fitRange 5 2 1 c0521 160 16 = true := by decide +kernel
theorem verify0521at176 : fitRange 5 2 1 c0521 176 16 = true := by decide +kernel
theorem verify0521at192 : fitRange 5 2 1 c0521 192 16 = true := by decide +kernel
theorem verify0521at208 : fitRange 5 2 1 c0521 208 16 = true := by decide +kernel
theorem verify0521at224 : fitRange 5 2 1 c0521 224 16 = true := by decide +kernel
theorem verify0521at240 : fitRange 5 2 1 c0521 240 16 = true := by decide +kernel
theorem verify0521at256 : fitRange 5 2 1 c0521 256 16 = true := by decide +kernel
theorem verify0521at272 : fitRange 5 2 1 c0521 272 16 = true := by decide +kernel
theorem verify0521at288 : fitRange 5 2 1 c0521 288 8 = true := by decide +kernel

theorem whole0521 : fitRange 5 2 1 c0521 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0521at0 verify0521at16) (fit_append (x:=16) (y:=16) verify0521at32 verify0521at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0521at64 verify0521at80) (fit_append (x:=16) (y:=16) verify0521at96 verify0521at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0521at128 verify0521at144) (fit_append (x:=16) (y:=16) verify0521at160 verify0521at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0521at192 verify0521at208) (fit_append (x:=16) (y:=16) verify0521at224 verify0521at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0521at256 verify0521at272) verify0521at288))
theorem count0521 : c0521.length = 296 := by decide +kernel

theorem fitted0521 : Fitted 5 2 1 EdenSix.c0521 := by
  have h : central 5 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 5 2 1 h) safe0521 whole0521 count0521 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0521
#print axioms EdenTri.Raw.fitted0521
