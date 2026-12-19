import TriRawFitBridge
import TriRawVerified
import TriRawAt0012
import S6Raw0012

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0012at0 : fitRange 0 1 2 c0012 0 16 = true := by decide +kernel
theorem verify0012at16 : fitRange 0 1 2 c0012 16 16 = true := by decide +kernel
theorem verify0012at32 : fitRange 0 1 2 c0012 32 16 = true := by decide +kernel
theorem verify0012at48 : fitRange 0 1 2 c0012 48 16 = true := by decide +kernel
theorem verify0012at64 : fitRange 0 1 2 c0012 64 16 = true := by decide +kernel
theorem verify0012at80 : fitRange 0 1 2 c0012 80 16 = true := by decide +kernel
theorem verify0012at96 : fitRange 0 1 2 c0012 96 16 = true := by decide +kernel
theorem verify0012at112 : fitRange 0 1 2 c0012 112 16 = true := by decide +kernel
theorem verify0012at128 : fitRange 0 1 2 c0012 128 16 = true := by decide +kernel
theorem verify0012at144 : fitRange 0 1 2 c0012 144 16 = true := by decide +kernel
theorem verify0012at160 : fitRange 0 1 2 c0012 160 16 = true := by decide +kernel
theorem verify0012at176 : fitRange 0 1 2 c0012 176 16 = true := by decide +kernel
theorem verify0012at192 : fitRange 0 1 2 c0012 192 16 = true := by decide +kernel
theorem verify0012at208 : fitRange 0 1 2 c0012 208 16 = true := by decide +kernel
theorem verify0012at224 : fitRange 0 1 2 c0012 224 16 = true := by decide +kernel
theorem verify0012at240 : fitRange 0 1 2 c0012 240 16 = true := by decide +kernel
theorem verify0012at256 : fitRange 0 1 2 c0012 256 16 = true := by decide +kernel
theorem verify0012at272 : fitRange 0 1 2 c0012 272 4 = true := by decide +kernel

theorem whole0012 : fitRange 0 1 2 c0012 0 276 = true :=
  (fit_append (x:=256) (y:=20) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0012at0 verify0012at16) (fit_append (x:=16) (y:=16) verify0012at32 verify0012at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0012at64 verify0012at80) (fit_append (x:=16) (y:=16) verify0012at96 verify0012at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0012at128 verify0012at144) (fit_append (x:=16) (y:=16) verify0012at160 verify0012at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0012at192 verify0012at208) (fit_append (x:=16) (y:=16) verify0012at224 verify0012at240)))) (fit_append (x:=16) (y:=4) verify0012at256 verify0012at272))
theorem count0012 : c0012.length = 276 := by decide +kernel

theorem fitted0012 : Fitted 0 1 2 EdenSix.c0012 := by
  have h : central 0 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 0 1 2 h) safe0012 whole0012 count0012 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0012
#print axioms EdenTri.Raw.fitted0012
