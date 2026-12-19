import TriRawFitBridge
import TriRawVerified
import TriRawAt0802
import S6Raw0802

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0802at0 : fitRange 8 0 2 c0802 0 16 = true := by decide +kernel
theorem verify0802at16 : fitRange 8 0 2 c0802 16 16 = true := by decide +kernel
theorem verify0802at32 : fitRange 8 0 2 c0802 32 16 = true := by decide +kernel
theorem verify0802at48 : fitRange 8 0 2 c0802 48 16 = true := by decide +kernel
theorem verify0802at64 : fitRange 8 0 2 c0802 64 16 = true := by decide +kernel
theorem verify0802at80 : fitRange 8 0 2 c0802 80 16 = true := by decide +kernel
theorem verify0802at96 : fitRange 8 0 2 c0802 96 16 = true := by decide +kernel
theorem verify0802at112 : fitRange 8 0 2 c0802 112 16 = true := by decide +kernel
theorem verify0802at128 : fitRange 8 0 2 c0802 128 16 = true := by decide +kernel
theorem verify0802at144 : fitRange 8 0 2 c0802 144 16 = true := by decide +kernel
theorem verify0802at160 : fitRange 8 0 2 c0802 160 16 = true := by decide +kernel
theorem verify0802at176 : fitRange 8 0 2 c0802 176 16 = true := by decide +kernel
theorem verify0802at192 : fitRange 8 0 2 c0802 192 16 = true := by decide +kernel
theorem verify0802at208 : fitRange 8 0 2 c0802 208 16 = true := by decide +kernel
theorem verify0802at224 : fitRange 8 0 2 c0802 224 16 = true := by decide +kernel
theorem verify0802at240 : fitRange 8 0 2 c0802 240 16 = true := by decide +kernel
theorem verify0802at256 : fitRange 8 0 2 c0802 256 16 = true := by decide +kernel
theorem verify0802at272 : fitRange 8 0 2 c0802 272 16 = true := by decide +kernel
theorem verify0802at288 : fitRange 8 0 2 c0802 288 16 = true := by decide +kernel
theorem verify0802at304 : fitRange 8 0 2 c0802 304 4 = true := by decide +kernel

theorem whole0802 : fitRange 8 0 2 c0802 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0802at0 verify0802at16) (fit_append (x:=16) (y:=16) verify0802at32 verify0802at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0802at64 verify0802at80) (fit_append (x:=16) (y:=16) verify0802at96 verify0802at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0802at128 verify0802at144) (fit_append (x:=16) (y:=16) verify0802at160 verify0802at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0802at192 verify0802at208) (fit_append (x:=16) (y:=16) verify0802at224 verify0802at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0802at256 verify0802at272) (fit_append (x:=16) (y:=4) verify0802at288 verify0802at304)))
theorem count0802 : c0802.length = 308 := by decide +kernel

theorem fitted0802 : Fitted 8 0 2 EdenSix.c0802 := by
  have h : central 8 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 8 0 2 h) safe0802 whole0802 count0802 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0802
#print axioms EdenTri.Raw.fitted0802
