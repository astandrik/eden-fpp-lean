import TriRawFitBridge
import TriRawVerified
import TriRawAt0301
import S6Raw0301

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0301at0 : fitRange 3 0 1 c0301 0 16 = true := by decide +kernel
theorem verify0301at16 : fitRange 3 0 1 c0301 16 16 = true := by decide +kernel
theorem verify0301at32 : fitRange 3 0 1 c0301 32 16 = true := by decide +kernel
theorem verify0301at48 : fitRange 3 0 1 c0301 48 16 = true := by decide +kernel
theorem verify0301at64 : fitRange 3 0 1 c0301 64 16 = true := by decide +kernel
theorem verify0301at80 : fitRange 3 0 1 c0301 80 16 = true := by decide +kernel
theorem verify0301at96 : fitRange 3 0 1 c0301 96 16 = true := by decide +kernel
theorem verify0301at112 : fitRange 3 0 1 c0301 112 16 = true := by decide +kernel
theorem verify0301at128 : fitRange 3 0 1 c0301 128 16 = true := by decide +kernel
theorem verify0301at144 : fitRange 3 0 1 c0301 144 16 = true := by decide +kernel
theorem verify0301at160 : fitRange 3 0 1 c0301 160 16 = true := by decide +kernel
theorem verify0301at176 : fitRange 3 0 1 c0301 176 16 = true := by decide +kernel
theorem verify0301at192 : fitRange 3 0 1 c0301 192 16 = true := by decide +kernel
theorem verify0301at208 : fitRange 3 0 1 c0301 208 16 = true := by decide +kernel
theorem verify0301at224 : fitRange 3 0 1 c0301 224 16 = true := by decide +kernel
theorem verify0301at240 : fitRange 3 0 1 c0301 240 16 = true := by decide +kernel
theorem verify0301at256 : fitRange 3 0 1 c0301 256 16 = true := by decide +kernel
theorem verify0301at272 : fitRange 3 0 1 c0301 272 16 = true := by decide +kernel

theorem whole0301 : fitRange 3 0 1 c0301 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0301at0 verify0301at16) (fit_append (x:=16) (y:=16) verify0301at32 verify0301at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0301at64 verify0301at80) (fit_append (x:=16) (y:=16) verify0301at96 verify0301at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0301at128 verify0301at144) (fit_append (x:=16) (y:=16) verify0301at160 verify0301at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0301at192 verify0301at208) (fit_append (x:=16) (y:=16) verify0301at224 verify0301at240)))) (fit_append (x:=16) (y:=16) verify0301at256 verify0301at272))
theorem count0301 : c0301.length = 288 := by decide +kernel

theorem fitted0301 : Fitted 3 0 1 EdenSix.c0301 := by
  have h : central 3 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 3 0 1 h) safe0301 whole0301 count0301 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0301
#print axioms EdenTri.Raw.fitted0301
