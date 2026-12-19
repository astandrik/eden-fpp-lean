import TriRawFitBridge
import TriRawVerified
import TriRawAt0220
import S6Raw0220

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0220at0 : fitRange 2 2 0 c0220 0 16 = true := by decide +kernel
theorem verify0220at16 : fitRange 2 2 0 c0220 16 16 = true := by decide +kernel
theorem verify0220at32 : fitRange 2 2 0 c0220 32 16 = true := by decide +kernel
theorem verify0220at48 : fitRange 2 2 0 c0220 48 16 = true := by decide +kernel
theorem verify0220at64 : fitRange 2 2 0 c0220 64 16 = true := by decide +kernel
theorem verify0220at80 : fitRange 2 2 0 c0220 80 16 = true := by decide +kernel
theorem verify0220at96 : fitRange 2 2 0 c0220 96 16 = true := by decide +kernel
theorem verify0220at112 : fitRange 2 2 0 c0220 112 16 = true := by decide +kernel
theorem verify0220at128 : fitRange 2 2 0 c0220 128 16 = true := by decide +kernel
theorem verify0220at144 : fitRange 2 2 0 c0220 144 16 = true := by decide +kernel
theorem verify0220at160 : fitRange 2 2 0 c0220 160 16 = true := by decide +kernel
theorem verify0220at176 : fitRange 2 2 0 c0220 176 16 = true := by decide +kernel
theorem verify0220at192 : fitRange 2 2 0 c0220 192 16 = true := by decide +kernel
theorem verify0220at208 : fitRange 2 2 0 c0220 208 16 = true := by decide +kernel
theorem verify0220at224 : fitRange 2 2 0 c0220 224 16 = true := by decide +kernel
theorem verify0220at240 : fitRange 2 2 0 c0220 240 16 = true := by decide +kernel
theorem verify0220at256 : fitRange 2 2 0 c0220 256 16 = true := by decide +kernel
theorem verify0220at272 : fitRange 2 2 0 c0220 272 12 = true := by decide +kernel

theorem whole0220 : fitRange 2 2 0 c0220 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0220at0 verify0220at16) (fit_append (x:=16) (y:=16) verify0220at32 verify0220at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0220at64 verify0220at80) (fit_append (x:=16) (y:=16) verify0220at96 verify0220at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0220at128 verify0220at144) (fit_append (x:=16) (y:=16) verify0220at160 verify0220at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0220at192 verify0220at208) (fit_append (x:=16) (y:=16) verify0220at224 verify0220at240)))) (fit_append (x:=16) (y:=12) verify0220at256 verify0220at272))
theorem count0220 : c0220.length = 284 := by decide +kernel

theorem fitted0220 : Fitted 2 2 0 EdenSix.c0220 := by
  have h : central 2 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 2 2 0 h) safe0220 whole0220 count0220 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0220
#print axioms EdenTri.Raw.fitted0220
