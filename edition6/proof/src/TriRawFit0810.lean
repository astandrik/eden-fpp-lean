import TriRawFitBridge
import TriRawVerified
import TriRawAt0810
import S6Raw0810

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0810at0 : fitRange 8 1 0 c0810 0 16 = true := by decide +kernel
theorem verify0810at16 : fitRange 8 1 0 c0810 16 16 = true := by decide +kernel
theorem verify0810at32 : fitRange 8 1 0 c0810 32 16 = true := by decide +kernel
theorem verify0810at48 : fitRange 8 1 0 c0810 48 16 = true := by decide +kernel
theorem verify0810at64 : fitRange 8 1 0 c0810 64 16 = true := by decide +kernel
theorem verify0810at80 : fitRange 8 1 0 c0810 80 16 = true := by decide +kernel
theorem verify0810at96 : fitRange 8 1 0 c0810 96 16 = true := by decide +kernel
theorem verify0810at112 : fitRange 8 1 0 c0810 112 16 = true := by decide +kernel
theorem verify0810at128 : fitRange 8 1 0 c0810 128 16 = true := by decide +kernel
theorem verify0810at144 : fitRange 8 1 0 c0810 144 16 = true := by decide +kernel
theorem verify0810at160 : fitRange 8 1 0 c0810 160 16 = true := by decide +kernel
theorem verify0810at176 : fitRange 8 1 0 c0810 176 16 = true := by decide +kernel
theorem verify0810at192 : fitRange 8 1 0 c0810 192 16 = true := by decide +kernel
theorem verify0810at208 : fitRange 8 1 0 c0810 208 16 = true := by decide +kernel
theorem verify0810at224 : fitRange 8 1 0 c0810 224 16 = true := by decide +kernel
theorem verify0810at240 : fitRange 8 1 0 c0810 240 16 = true := by decide +kernel
theorem verify0810at256 : fitRange 8 1 0 c0810 256 16 = true := by decide +kernel
theorem verify0810at272 : fitRange 8 1 0 c0810 272 16 = true := by decide +kernel
theorem verify0810at288 : fitRange 8 1 0 c0810 288 16 = true := by decide +kernel
theorem verify0810at304 : fitRange 8 1 0 c0810 304 4 = true := by decide +kernel

theorem whole0810 : fitRange 8 1 0 c0810 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0810at0 verify0810at16) (fit_append (x:=16) (y:=16) verify0810at32 verify0810at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0810at64 verify0810at80) (fit_append (x:=16) (y:=16) verify0810at96 verify0810at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0810at128 verify0810at144) (fit_append (x:=16) (y:=16) verify0810at160 verify0810at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0810at192 verify0810at208) (fit_append (x:=16) (y:=16) verify0810at224 verify0810at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0810at256 verify0810at272) (fit_append (x:=16) (y:=4) verify0810at288 verify0810at304)))
theorem count0810 : c0810.length = 308 := by decide +kernel

theorem fitted0810 : Fitted 8 1 0 EdenSix.c0810 := by
  have h : central 8 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 8 1 0 h) safe0810 whole0810 count0810 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0810
#print axioms EdenTri.Raw.fitted0810
