import TriRawFitBridge
import TriRawVerified
import TriRawAt0511
import S6Raw0511

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0511at0 : fitRange 5 1 1 c0511 0 16 = true := by decide +kernel
theorem verify0511at16 : fitRange 5 1 1 c0511 16 16 = true := by decide +kernel
theorem verify0511at32 : fitRange 5 1 1 c0511 32 16 = true := by decide +kernel
theorem verify0511at48 : fitRange 5 1 1 c0511 48 16 = true := by decide +kernel
theorem verify0511at64 : fitRange 5 1 1 c0511 64 16 = true := by decide +kernel
theorem verify0511at80 : fitRange 5 1 1 c0511 80 16 = true := by decide +kernel
theorem verify0511at96 : fitRange 5 1 1 c0511 96 16 = true := by decide +kernel
theorem verify0511at112 : fitRange 5 1 1 c0511 112 16 = true := by decide +kernel
theorem verify0511at128 : fitRange 5 1 1 c0511 128 16 = true := by decide +kernel
theorem verify0511at144 : fitRange 5 1 1 c0511 144 16 = true := by decide +kernel
theorem verify0511at160 : fitRange 5 1 1 c0511 160 16 = true := by decide +kernel
theorem verify0511at176 : fitRange 5 1 1 c0511 176 16 = true := by decide +kernel
theorem verify0511at192 : fitRange 5 1 1 c0511 192 16 = true := by decide +kernel
theorem verify0511at208 : fitRange 5 1 1 c0511 208 16 = true := by decide +kernel
theorem verify0511at224 : fitRange 5 1 1 c0511 224 16 = true := by decide +kernel
theorem verify0511at240 : fitRange 5 1 1 c0511 240 16 = true := by decide +kernel
theorem verify0511at256 : fitRange 5 1 1 c0511 256 16 = true := by decide +kernel
theorem verify0511at272 : fitRange 5 1 1 c0511 272 16 = true := by decide +kernel
theorem verify0511at288 : fitRange 5 1 1 c0511 288 8 = true := by decide +kernel

theorem whole0511 : fitRange 5 1 1 c0511 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0511at0 verify0511at16) (fit_append (x:=16) (y:=16) verify0511at32 verify0511at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0511at64 verify0511at80) (fit_append (x:=16) (y:=16) verify0511at96 verify0511at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0511at128 verify0511at144) (fit_append (x:=16) (y:=16) verify0511at160 verify0511at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0511at192 verify0511at208) (fit_append (x:=16) (y:=16) verify0511at224 verify0511at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0511at256 verify0511at272) verify0511at288))
theorem count0511 : c0511.length = 296 := by decide +kernel

theorem fitted0511 : Fitted 5 1 1 EdenSix.c0511 := by
  have h : central 5 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 5 1 1 h) safe0511 whole0511 count0511 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0511
#print axioms EdenTri.Raw.fitted0511
