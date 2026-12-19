import TriRawFitBridge
import TriRawVerified
import TriRawAt0112
import S6Raw0112

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0112at0 : fitRange 1 1 2 c0112 0 16 = true := by decide +kernel
theorem verify0112at16 : fitRange 1 1 2 c0112 16 16 = true := by decide +kernel
theorem verify0112at32 : fitRange 1 1 2 c0112 32 16 = true := by decide +kernel
theorem verify0112at48 : fitRange 1 1 2 c0112 48 16 = true := by decide +kernel
theorem verify0112at64 : fitRange 1 1 2 c0112 64 16 = true := by decide +kernel
theorem verify0112at80 : fitRange 1 1 2 c0112 80 16 = true := by decide +kernel
theorem verify0112at96 : fitRange 1 1 2 c0112 96 16 = true := by decide +kernel
theorem verify0112at112 : fitRange 1 1 2 c0112 112 16 = true := by decide +kernel
theorem verify0112at128 : fitRange 1 1 2 c0112 128 16 = true := by decide +kernel
theorem verify0112at144 : fitRange 1 1 2 c0112 144 16 = true := by decide +kernel
theorem verify0112at160 : fitRange 1 1 2 c0112 160 16 = true := by decide +kernel
theorem verify0112at176 : fitRange 1 1 2 c0112 176 16 = true := by decide +kernel
theorem verify0112at192 : fitRange 1 1 2 c0112 192 16 = true := by decide +kernel
theorem verify0112at208 : fitRange 1 1 2 c0112 208 16 = true := by decide +kernel
theorem verify0112at224 : fitRange 1 1 2 c0112 224 16 = true := by decide +kernel
theorem verify0112at240 : fitRange 1 1 2 c0112 240 16 = true := by decide +kernel
theorem verify0112at256 : fitRange 1 1 2 c0112 256 16 = true := by decide +kernel
theorem verify0112at272 : fitRange 1 1 2 c0112 272 8 = true := by decide +kernel

theorem whole0112 : fitRange 1 1 2 c0112 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0112at0 verify0112at16) (fit_append (x:=16) (y:=16) verify0112at32 verify0112at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0112at64 verify0112at80) (fit_append (x:=16) (y:=16) verify0112at96 verify0112at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0112at128 verify0112at144) (fit_append (x:=16) (y:=16) verify0112at160 verify0112at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0112at192 verify0112at208) (fit_append (x:=16) (y:=16) verify0112at224 verify0112at240)))) (fit_append (x:=16) (y:=8) verify0112at256 verify0112at272))
theorem count0112 : c0112.length = 280 := by decide +kernel

theorem fitted0112 : Fitted 1 1 2 EdenSix.c0112 := by
  have h : central 1 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 1 1 2 h) safe0112 whole0112 count0112 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0112
#print axioms EdenTri.Raw.fitted0112
