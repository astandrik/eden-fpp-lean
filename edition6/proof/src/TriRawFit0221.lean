import TriRawFitBridge
import TriRawVerified
import TriRawAt0221
import S6Raw0221

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0221at0 : fitRange 2 2 1 c0221 0 16 = true := by decide +kernel
theorem verify0221at16 : fitRange 2 2 1 c0221 16 16 = true := by decide +kernel
theorem verify0221at32 : fitRange 2 2 1 c0221 32 16 = true := by decide +kernel
theorem verify0221at48 : fitRange 2 2 1 c0221 48 16 = true := by decide +kernel
theorem verify0221at64 : fitRange 2 2 1 c0221 64 16 = true := by decide +kernel
theorem verify0221at80 : fitRange 2 2 1 c0221 80 16 = true := by decide +kernel
theorem verify0221at96 : fitRange 2 2 1 c0221 96 16 = true := by decide +kernel
theorem verify0221at112 : fitRange 2 2 1 c0221 112 16 = true := by decide +kernel
theorem verify0221at128 : fitRange 2 2 1 c0221 128 16 = true := by decide +kernel
theorem verify0221at144 : fitRange 2 2 1 c0221 144 16 = true := by decide +kernel
theorem verify0221at160 : fitRange 2 2 1 c0221 160 16 = true := by decide +kernel
theorem verify0221at176 : fitRange 2 2 1 c0221 176 16 = true := by decide +kernel
theorem verify0221at192 : fitRange 2 2 1 c0221 192 16 = true := by decide +kernel
theorem verify0221at208 : fitRange 2 2 1 c0221 208 16 = true := by decide +kernel
theorem verify0221at224 : fitRange 2 2 1 c0221 224 16 = true := by decide +kernel
theorem verify0221at240 : fitRange 2 2 1 c0221 240 16 = true := by decide +kernel
theorem verify0221at256 : fitRange 2 2 1 c0221 256 16 = true := by decide +kernel
theorem verify0221at272 : fitRange 2 2 1 c0221 272 12 = true := by decide +kernel

theorem whole0221 : fitRange 2 2 1 c0221 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0221at0 verify0221at16) (fit_append (x:=16) (y:=16) verify0221at32 verify0221at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0221at64 verify0221at80) (fit_append (x:=16) (y:=16) verify0221at96 verify0221at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0221at128 verify0221at144) (fit_append (x:=16) (y:=16) verify0221at160 verify0221at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0221at192 verify0221at208) (fit_append (x:=16) (y:=16) verify0221at224 verify0221at240)))) (fit_append (x:=16) (y:=12) verify0221at256 verify0221at272))
theorem count0221 : c0221.length = 284 := by decide +kernel

theorem fitted0221 : Fitted 2 2 1 EdenSix.c0221 := by
  have h : central 2 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 2 2 1 h) safe0221 whole0221 count0221 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0221
#print axioms EdenTri.Raw.fitted0221
