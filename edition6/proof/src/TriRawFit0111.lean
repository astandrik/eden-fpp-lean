import TriRawFitBridge
import TriRawVerified
import TriRawAt0111
import S6Raw0111

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0111at0 : fitRange 1 1 1 c0111 0 16 = true := by decide +kernel
theorem verify0111at16 : fitRange 1 1 1 c0111 16 16 = true := by decide +kernel
theorem verify0111at32 : fitRange 1 1 1 c0111 32 16 = true := by decide +kernel
theorem verify0111at48 : fitRange 1 1 1 c0111 48 16 = true := by decide +kernel
theorem verify0111at64 : fitRange 1 1 1 c0111 64 16 = true := by decide +kernel
theorem verify0111at80 : fitRange 1 1 1 c0111 80 16 = true := by decide +kernel
theorem verify0111at96 : fitRange 1 1 1 c0111 96 16 = true := by decide +kernel
theorem verify0111at112 : fitRange 1 1 1 c0111 112 16 = true := by decide +kernel
theorem verify0111at128 : fitRange 1 1 1 c0111 128 16 = true := by decide +kernel
theorem verify0111at144 : fitRange 1 1 1 c0111 144 16 = true := by decide +kernel
theorem verify0111at160 : fitRange 1 1 1 c0111 160 16 = true := by decide +kernel
theorem verify0111at176 : fitRange 1 1 1 c0111 176 16 = true := by decide +kernel
theorem verify0111at192 : fitRange 1 1 1 c0111 192 16 = true := by decide +kernel
theorem verify0111at208 : fitRange 1 1 1 c0111 208 16 = true := by decide +kernel
theorem verify0111at224 : fitRange 1 1 1 c0111 224 16 = true := by decide +kernel
theorem verify0111at240 : fitRange 1 1 1 c0111 240 16 = true := by decide +kernel
theorem verify0111at256 : fitRange 1 1 1 c0111 256 16 = true := by decide +kernel
theorem verify0111at272 : fitRange 1 1 1 c0111 272 8 = true := by decide +kernel

theorem whole0111 : fitRange 1 1 1 c0111 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0111at0 verify0111at16) (fit_append (x:=16) (y:=16) verify0111at32 verify0111at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0111at64 verify0111at80) (fit_append (x:=16) (y:=16) verify0111at96 verify0111at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0111at128 verify0111at144) (fit_append (x:=16) (y:=16) verify0111at160 verify0111at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0111at192 verify0111at208) (fit_append (x:=16) (y:=16) verify0111at224 verify0111at240)))) (fit_append (x:=16) (y:=8) verify0111at256 verify0111at272))
theorem count0111 : c0111.length = 280 := by decide +kernel

theorem fitted0111 : Fitted 1 1 1 EdenSix.c0111 := by
  have h : central 1 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 1 1 1 h) safe0111 whole0111 count0111 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0111
#print axioms EdenTri.Raw.fitted0111
