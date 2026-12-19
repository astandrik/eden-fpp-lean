import TriRawFitBridge
import TriRawVerified
import TriRawAt0300
import S6Raw0300

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0300at0 : fitRange 3 0 0 c0300 0 16 = true := by decide +kernel
theorem verify0300at16 : fitRange 3 0 0 c0300 16 16 = true := by decide +kernel
theorem verify0300at32 : fitRange 3 0 0 c0300 32 16 = true := by decide +kernel
theorem verify0300at48 : fitRange 3 0 0 c0300 48 16 = true := by decide +kernel
theorem verify0300at64 : fitRange 3 0 0 c0300 64 16 = true := by decide +kernel
theorem verify0300at80 : fitRange 3 0 0 c0300 80 16 = true := by decide +kernel
theorem verify0300at96 : fitRange 3 0 0 c0300 96 16 = true := by decide +kernel
theorem verify0300at112 : fitRange 3 0 0 c0300 112 16 = true := by decide +kernel
theorem verify0300at128 : fitRange 3 0 0 c0300 128 16 = true := by decide +kernel
theorem verify0300at144 : fitRange 3 0 0 c0300 144 16 = true := by decide +kernel
theorem verify0300at160 : fitRange 3 0 0 c0300 160 16 = true := by decide +kernel
theorem verify0300at176 : fitRange 3 0 0 c0300 176 16 = true := by decide +kernel
theorem verify0300at192 : fitRange 3 0 0 c0300 192 16 = true := by decide +kernel
theorem verify0300at208 : fitRange 3 0 0 c0300 208 16 = true := by decide +kernel
theorem verify0300at224 : fitRange 3 0 0 c0300 224 16 = true := by decide +kernel
theorem verify0300at240 : fitRange 3 0 0 c0300 240 16 = true := by decide +kernel
theorem verify0300at256 : fitRange 3 0 0 c0300 256 16 = true := by decide +kernel
theorem verify0300at272 : fitRange 3 0 0 c0300 272 16 = true := by decide +kernel

theorem whole0300 : fitRange 3 0 0 c0300 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0300at0 verify0300at16) (fit_append (x:=16) (y:=16) verify0300at32 verify0300at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0300at64 verify0300at80) (fit_append (x:=16) (y:=16) verify0300at96 verify0300at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0300at128 verify0300at144) (fit_append (x:=16) (y:=16) verify0300at160 verify0300at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0300at192 verify0300at208) (fit_append (x:=16) (y:=16) verify0300at224 verify0300at240)))) (fit_append (x:=16) (y:=16) verify0300at256 verify0300at272))
theorem count0300 : c0300.length = 288 := by decide +kernel

theorem fitted0300 : Fitted 3 0 0 EdenSix.c0300 := by
  have h : central 3 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 3 0 0 h) safe0300 whole0300 count0300 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0300
#print axioms EdenTri.Raw.fitted0300
