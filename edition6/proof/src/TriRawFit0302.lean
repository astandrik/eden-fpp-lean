import TriRawFitBridge
import TriRawVerified
import TriRawAt0302
import S6Raw0302

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0302at0 : fitRange 3 0 2 c0302 0 16 = true := by decide +kernel
theorem verify0302at16 : fitRange 3 0 2 c0302 16 16 = true := by decide +kernel
theorem verify0302at32 : fitRange 3 0 2 c0302 32 16 = true := by decide +kernel
theorem verify0302at48 : fitRange 3 0 2 c0302 48 16 = true := by decide +kernel
theorem verify0302at64 : fitRange 3 0 2 c0302 64 16 = true := by decide +kernel
theorem verify0302at80 : fitRange 3 0 2 c0302 80 16 = true := by decide +kernel
theorem verify0302at96 : fitRange 3 0 2 c0302 96 16 = true := by decide +kernel
theorem verify0302at112 : fitRange 3 0 2 c0302 112 16 = true := by decide +kernel
theorem verify0302at128 : fitRange 3 0 2 c0302 128 16 = true := by decide +kernel
theorem verify0302at144 : fitRange 3 0 2 c0302 144 16 = true := by decide +kernel
theorem verify0302at160 : fitRange 3 0 2 c0302 160 16 = true := by decide +kernel
theorem verify0302at176 : fitRange 3 0 2 c0302 176 16 = true := by decide +kernel
theorem verify0302at192 : fitRange 3 0 2 c0302 192 16 = true := by decide +kernel
theorem verify0302at208 : fitRange 3 0 2 c0302 208 16 = true := by decide +kernel
theorem verify0302at224 : fitRange 3 0 2 c0302 224 16 = true := by decide +kernel
theorem verify0302at240 : fitRange 3 0 2 c0302 240 16 = true := by decide +kernel
theorem verify0302at256 : fitRange 3 0 2 c0302 256 16 = true := by decide +kernel
theorem verify0302at272 : fitRange 3 0 2 c0302 272 16 = true := by decide +kernel

theorem whole0302 : fitRange 3 0 2 c0302 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0302at0 verify0302at16) (fit_append (x:=16) (y:=16) verify0302at32 verify0302at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0302at64 verify0302at80) (fit_append (x:=16) (y:=16) verify0302at96 verify0302at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0302at128 verify0302at144) (fit_append (x:=16) (y:=16) verify0302at160 verify0302at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0302at192 verify0302at208) (fit_append (x:=16) (y:=16) verify0302at224 verify0302at240)))) (fit_append (x:=16) (y:=16) verify0302at256 verify0302at272))
theorem count0302 : c0302.length = 288 := by decide +kernel

theorem fitted0302 : Fitted 3 0 2 EdenSix.c0302 := by
  have h : central 3 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 3 0 2 h) safe0302 whole0302 count0302 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0302
#print axioms EdenTri.Raw.fitted0302
