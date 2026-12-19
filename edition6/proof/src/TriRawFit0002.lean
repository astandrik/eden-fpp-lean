import TriRawFitBridge
import TriRawVerified
import TriRawAt0002
import S6Raw0002

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0002at0 : fitRange 0 0 2 c0002 0 16 = true := by decide +kernel
theorem verify0002at16 : fitRange 0 0 2 c0002 16 16 = true := by decide +kernel
theorem verify0002at32 : fitRange 0 0 2 c0002 32 16 = true := by decide +kernel
theorem verify0002at48 : fitRange 0 0 2 c0002 48 16 = true := by decide +kernel
theorem verify0002at64 : fitRange 0 0 2 c0002 64 16 = true := by decide +kernel
theorem verify0002at80 : fitRange 0 0 2 c0002 80 16 = true := by decide +kernel
theorem verify0002at96 : fitRange 0 0 2 c0002 96 16 = true := by decide +kernel
theorem verify0002at112 : fitRange 0 0 2 c0002 112 16 = true := by decide +kernel
theorem verify0002at128 : fitRange 0 0 2 c0002 128 16 = true := by decide +kernel
theorem verify0002at144 : fitRange 0 0 2 c0002 144 16 = true := by decide +kernel
theorem verify0002at160 : fitRange 0 0 2 c0002 160 16 = true := by decide +kernel
theorem verify0002at176 : fitRange 0 0 2 c0002 176 16 = true := by decide +kernel
theorem verify0002at192 : fitRange 0 0 2 c0002 192 16 = true := by decide +kernel
theorem verify0002at208 : fitRange 0 0 2 c0002 208 16 = true := by decide +kernel
theorem verify0002at224 : fitRange 0 0 2 c0002 224 16 = true := by decide +kernel
theorem verify0002at240 : fitRange 0 0 2 c0002 240 16 = true := by decide +kernel
theorem verify0002at256 : fitRange 0 0 2 c0002 256 16 = true := by decide +kernel
theorem verify0002at272 : fitRange 0 0 2 c0002 272 4 = true := by decide +kernel

theorem whole0002 : fitRange 0 0 2 c0002 0 276 = true :=
  (fit_append (x:=256) (y:=20) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0002at0 verify0002at16) (fit_append (x:=16) (y:=16) verify0002at32 verify0002at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0002at64 verify0002at80) (fit_append (x:=16) (y:=16) verify0002at96 verify0002at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0002at128 verify0002at144) (fit_append (x:=16) (y:=16) verify0002at160 verify0002at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0002at192 verify0002at208) (fit_append (x:=16) (y:=16) verify0002at224 verify0002at240)))) (fit_append (x:=16) (y:=4) verify0002at256 verify0002at272))
theorem count0002 : c0002.length = 276 := by decide +kernel

theorem fitted0002 : Fitted 0 0 2 EdenSix.c0002 := by
  have h : central 0 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 0 0 2 h) safe0002 whole0002 count0002 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0002
#print axioms EdenTri.Raw.fitted0002
