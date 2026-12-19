import TriRawFitBridge
import TriRawVerified
import TriRawAt0222
import S6Raw0222

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0222at0 : fitRange 2 2 2 c0222 0 16 = true := by decide +kernel
theorem verify0222at16 : fitRange 2 2 2 c0222 16 16 = true := by decide +kernel
theorem verify0222at32 : fitRange 2 2 2 c0222 32 16 = true := by decide +kernel
theorem verify0222at48 : fitRange 2 2 2 c0222 48 16 = true := by decide +kernel
theorem verify0222at64 : fitRange 2 2 2 c0222 64 16 = true := by decide +kernel
theorem verify0222at80 : fitRange 2 2 2 c0222 80 16 = true := by decide +kernel
theorem verify0222at96 : fitRange 2 2 2 c0222 96 16 = true := by decide +kernel
theorem verify0222at112 : fitRange 2 2 2 c0222 112 16 = true := by decide +kernel
theorem verify0222at128 : fitRange 2 2 2 c0222 128 16 = true := by decide +kernel
theorem verify0222at144 : fitRange 2 2 2 c0222 144 16 = true := by decide +kernel
theorem verify0222at160 : fitRange 2 2 2 c0222 160 16 = true := by decide +kernel
theorem verify0222at176 : fitRange 2 2 2 c0222 176 16 = true := by decide +kernel
theorem verify0222at192 : fitRange 2 2 2 c0222 192 16 = true := by decide +kernel
theorem verify0222at208 : fitRange 2 2 2 c0222 208 16 = true := by decide +kernel
theorem verify0222at224 : fitRange 2 2 2 c0222 224 16 = true := by decide +kernel
theorem verify0222at240 : fitRange 2 2 2 c0222 240 16 = true := by decide +kernel
theorem verify0222at256 : fitRange 2 2 2 c0222 256 16 = true := by decide +kernel
theorem verify0222at272 : fitRange 2 2 2 c0222 272 12 = true := by decide +kernel

theorem whole0222 : fitRange 2 2 2 c0222 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0222at0 verify0222at16) (fit_append (x:=16) (y:=16) verify0222at32 verify0222at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0222at64 verify0222at80) (fit_append (x:=16) (y:=16) verify0222at96 verify0222at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0222at128 verify0222at144) (fit_append (x:=16) (y:=16) verify0222at160 verify0222at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0222at192 verify0222at208) (fit_append (x:=16) (y:=16) verify0222at224 verify0222at240)))) (fit_append (x:=16) (y:=12) verify0222at256 verify0222at272))
theorem count0222 : c0222.length = 284 := by decide +kernel

theorem fitted0222 : Fitted 2 2 2 EdenSix.c0222 := by
  have h : central 2 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 2 2 2 h) safe0222 whole0222 count0222 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0222
#print axioms EdenTri.Raw.fitted0222
