import TriRawFitBridge
import TriRawVerified
import TriRawAt0800
import S6Raw0800

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0800at0 : fitRange 8 0 0 c0800 0 16 = true := by decide +kernel
theorem verify0800at16 : fitRange 8 0 0 c0800 16 16 = true := by decide +kernel
theorem verify0800at32 : fitRange 8 0 0 c0800 32 16 = true := by decide +kernel
theorem verify0800at48 : fitRange 8 0 0 c0800 48 16 = true := by decide +kernel
theorem verify0800at64 : fitRange 8 0 0 c0800 64 16 = true := by decide +kernel
theorem verify0800at80 : fitRange 8 0 0 c0800 80 16 = true := by decide +kernel
theorem verify0800at96 : fitRange 8 0 0 c0800 96 16 = true := by decide +kernel
theorem verify0800at112 : fitRange 8 0 0 c0800 112 16 = true := by decide +kernel
theorem verify0800at128 : fitRange 8 0 0 c0800 128 16 = true := by decide +kernel
theorem verify0800at144 : fitRange 8 0 0 c0800 144 16 = true := by decide +kernel
theorem verify0800at160 : fitRange 8 0 0 c0800 160 16 = true := by decide +kernel
theorem verify0800at176 : fitRange 8 0 0 c0800 176 16 = true := by decide +kernel
theorem verify0800at192 : fitRange 8 0 0 c0800 192 16 = true := by decide +kernel
theorem verify0800at208 : fitRange 8 0 0 c0800 208 16 = true := by decide +kernel
theorem verify0800at224 : fitRange 8 0 0 c0800 224 16 = true := by decide +kernel
theorem verify0800at240 : fitRange 8 0 0 c0800 240 16 = true := by decide +kernel
theorem verify0800at256 : fitRange 8 0 0 c0800 256 16 = true := by decide +kernel
theorem verify0800at272 : fitRange 8 0 0 c0800 272 16 = true := by decide +kernel
theorem verify0800at288 : fitRange 8 0 0 c0800 288 16 = true := by decide +kernel
theorem verify0800at304 : fitRange 8 0 0 c0800 304 4 = true := by decide +kernel

theorem whole0800 : fitRange 8 0 0 c0800 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0800at0 verify0800at16) (fit_append (x:=16) (y:=16) verify0800at32 verify0800at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0800at64 verify0800at80) (fit_append (x:=16) (y:=16) verify0800at96 verify0800at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0800at128 verify0800at144) (fit_append (x:=16) (y:=16) verify0800at160 verify0800at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0800at192 verify0800at208) (fit_append (x:=16) (y:=16) verify0800at224 verify0800at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0800at256 verify0800at272) (fit_append (x:=16) (y:=4) verify0800at288 verify0800at304)))
theorem count0800 : c0800.length = 308 := by decide +kernel

theorem fitted0800 : Fitted 8 0 0 EdenSix.c0800 := by
  have h : central 8 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 8 0 0 h) safe0800 whole0800 count0800 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0800
#print axioms EdenTri.Raw.fitted0800
