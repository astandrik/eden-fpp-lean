import TriRawFitBridge
import TriRawVerified
import TriRawAt0210
import S6Raw0210

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0210at0 : fitRange 2 1 0 c0210 0 16 = true := by decide +kernel
theorem verify0210at16 : fitRange 2 1 0 c0210 16 16 = true := by decide +kernel
theorem verify0210at32 : fitRange 2 1 0 c0210 32 16 = true := by decide +kernel
theorem verify0210at48 : fitRange 2 1 0 c0210 48 16 = true := by decide +kernel
theorem verify0210at64 : fitRange 2 1 0 c0210 64 16 = true := by decide +kernel
theorem verify0210at80 : fitRange 2 1 0 c0210 80 16 = true := by decide +kernel
theorem verify0210at96 : fitRange 2 1 0 c0210 96 16 = true := by decide +kernel
theorem verify0210at112 : fitRange 2 1 0 c0210 112 16 = true := by decide +kernel
theorem verify0210at128 : fitRange 2 1 0 c0210 128 16 = true := by decide +kernel
theorem verify0210at144 : fitRange 2 1 0 c0210 144 16 = true := by decide +kernel
theorem verify0210at160 : fitRange 2 1 0 c0210 160 16 = true := by decide +kernel
theorem verify0210at176 : fitRange 2 1 0 c0210 176 16 = true := by decide +kernel
theorem verify0210at192 : fitRange 2 1 0 c0210 192 16 = true := by decide +kernel
theorem verify0210at208 : fitRange 2 1 0 c0210 208 16 = true := by decide +kernel
theorem verify0210at224 : fitRange 2 1 0 c0210 224 16 = true := by decide +kernel
theorem verify0210at240 : fitRange 2 1 0 c0210 240 16 = true := by decide +kernel
theorem verify0210at256 : fitRange 2 1 0 c0210 256 16 = true := by decide +kernel
theorem verify0210at272 : fitRange 2 1 0 c0210 272 12 = true := by decide +kernel

theorem whole0210 : fitRange 2 1 0 c0210 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0210at0 verify0210at16) (fit_append (x:=16) (y:=16) verify0210at32 verify0210at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0210at64 verify0210at80) (fit_append (x:=16) (y:=16) verify0210at96 verify0210at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0210at128 verify0210at144) (fit_append (x:=16) (y:=16) verify0210at160 verify0210at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0210at192 verify0210at208) (fit_append (x:=16) (y:=16) verify0210at224 verify0210at240)))) (fit_append (x:=16) (y:=12) verify0210at256 verify0210at272))
theorem count0210 : c0210.length = 284 := by decide +kernel

theorem fitted0210 : Fitted 2 1 0 EdenSix.c0210 := by
  have h : central 2 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 2 1 0 h) safe0210 whole0210 count0210 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0210
#print axioms EdenTri.Raw.fitted0210
