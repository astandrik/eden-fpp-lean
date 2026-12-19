import TriRawFitBridge
import TriRawVerified
import TriRawAt0600
import S6Raw0600

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0600at0 : fitRange 6 0 0 c0600 0 16 = true := by decide +kernel
theorem verify0600at16 : fitRange 6 0 0 c0600 16 16 = true := by decide +kernel
theorem verify0600at32 : fitRange 6 0 0 c0600 32 16 = true := by decide +kernel
theorem verify0600at48 : fitRange 6 0 0 c0600 48 16 = true := by decide +kernel
theorem verify0600at64 : fitRange 6 0 0 c0600 64 16 = true := by decide +kernel
theorem verify0600at80 : fitRange 6 0 0 c0600 80 16 = true := by decide +kernel
theorem verify0600at96 : fitRange 6 0 0 c0600 96 16 = true := by decide +kernel
theorem verify0600at112 : fitRange 6 0 0 c0600 112 16 = true := by decide +kernel
theorem verify0600at128 : fitRange 6 0 0 c0600 128 16 = true := by decide +kernel
theorem verify0600at144 : fitRange 6 0 0 c0600 144 16 = true := by decide +kernel
theorem verify0600at160 : fitRange 6 0 0 c0600 160 16 = true := by decide +kernel
theorem verify0600at176 : fitRange 6 0 0 c0600 176 16 = true := by decide +kernel
theorem verify0600at192 : fitRange 6 0 0 c0600 192 16 = true := by decide +kernel
theorem verify0600at208 : fitRange 6 0 0 c0600 208 16 = true := by decide +kernel
theorem verify0600at224 : fitRange 6 0 0 c0600 224 16 = true := by decide +kernel
theorem verify0600at240 : fitRange 6 0 0 c0600 240 16 = true := by decide +kernel
theorem verify0600at256 : fitRange 6 0 0 c0600 256 16 = true := by decide +kernel
theorem verify0600at272 : fitRange 6 0 0 c0600 272 16 = true := by decide +kernel
theorem verify0600at288 : fitRange 6 0 0 c0600 288 12 = true := by decide +kernel

theorem whole0600 : fitRange 6 0 0 c0600 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0600at0 verify0600at16) (fit_append (x:=16) (y:=16) verify0600at32 verify0600at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0600at64 verify0600at80) (fit_append (x:=16) (y:=16) verify0600at96 verify0600at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0600at128 verify0600at144) (fit_append (x:=16) (y:=16) verify0600at160 verify0600at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0600at192 verify0600at208) (fit_append (x:=16) (y:=16) verify0600at224 verify0600at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0600at256 verify0600at272) verify0600at288))
theorem count0600 : c0600.length = 300 := by decide +kernel

theorem fitted0600 : Fitted 6 0 0 EdenSix.c0600 := by
  have h : central 6 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 6 0 0 h) safe0600 whole0600 count0600 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0600
#print axioms EdenTri.Raw.fitted0600
