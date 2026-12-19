import TriRawFitBridge
import TriRawVerified
import TriRawAt0100
import S6Raw0100

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0100at0 : fitRange 1 0 0 c0100 0 16 = true := by decide +kernel
theorem verify0100at16 : fitRange 1 0 0 c0100 16 16 = true := by decide +kernel
theorem verify0100at32 : fitRange 1 0 0 c0100 32 16 = true := by decide +kernel
theorem verify0100at48 : fitRange 1 0 0 c0100 48 16 = true := by decide +kernel
theorem verify0100at64 : fitRange 1 0 0 c0100 64 16 = true := by decide +kernel
theorem verify0100at80 : fitRange 1 0 0 c0100 80 16 = true := by decide +kernel
theorem verify0100at96 : fitRange 1 0 0 c0100 96 16 = true := by decide +kernel
theorem verify0100at112 : fitRange 1 0 0 c0100 112 16 = true := by decide +kernel
theorem verify0100at128 : fitRange 1 0 0 c0100 128 16 = true := by decide +kernel
theorem verify0100at144 : fitRange 1 0 0 c0100 144 16 = true := by decide +kernel
theorem verify0100at160 : fitRange 1 0 0 c0100 160 16 = true := by decide +kernel
theorem verify0100at176 : fitRange 1 0 0 c0100 176 16 = true := by decide +kernel
theorem verify0100at192 : fitRange 1 0 0 c0100 192 16 = true := by decide +kernel
theorem verify0100at208 : fitRange 1 0 0 c0100 208 16 = true := by decide +kernel
theorem verify0100at224 : fitRange 1 0 0 c0100 224 16 = true := by decide +kernel
theorem verify0100at240 : fitRange 1 0 0 c0100 240 16 = true := by decide +kernel
theorem verify0100at256 : fitRange 1 0 0 c0100 256 16 = true := by decide +kernel
theorem verify0100at272 : fitRange 1 0 0 c0100 272 8 = true := by decide +kernel

theorem whole0100 : fitRange 1 0 0 c0100 0 280 = true :=
  (fit_append (x:=256) (y:=24) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0100at0 verify0100at16) (fit_append (x:=16) (y:=16) verify0100at32 verify0100at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0100at64 verify0100at80) (fit_append (x:=16) (y:=16) verify0100at96 verify0100at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0100at128 verify0100at144) (fit_append (x:=16) (y:=16) verify0100at160 verify0100at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0100at192 verify0100at208) (fit_append (x:=16) (y:=16) verify0100at224 verify0100at240)))) (fit_append (x:=16) (y:=8) verify0100at256 verify0100at272))
theorem count0100 : c0100.length = 280 := by decide +kernel

theorem fitted0100 : Fitted 1 0 0 EdenSix.c0100 := by
  have h : central 1 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 1 0 0 h) safe0100 whole0100 count0100 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0100
#print axioms EdenTri.Raw.fitted0100
