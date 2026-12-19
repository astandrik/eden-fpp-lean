import TriRawFitBridge
import TriRawVerified
import TriRawAt0820
import S6Raw0820

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0820at0 : fitRange 8 2 0 c0820 0 16 = true := by decide +kernel
theorem verify0820at16 : fitRange 8 2 0 c0820 16 16 = true := by decide +kernel
theorem verify0820at32 : fitRange 8 2 0 c0820 32 16 = true := by decide +kernel
theorem verify0820at48 : fitRange 8 2 0 c0820 48 16 = true := by decide +kernel
theorem verify0820at64 : fitRange 8 2 0 c0820 64 16 = true := by decide +kernel
theorem verify0820at80 : fitRange 8 2 0 c0820 80 16 = true := by decide +kernel
theorem verify0820at96 : fitRange 8 2 0 c0820 96 16 = true := by decide +kernel
theorem verify0820at112 : fitRange 8 2 0 c0820 112 16 = true := by decide +kernel
theorem verify0820at128 : fitRange 8 2 0 c0820 128 16 = true := by decide +kernel
theorem verify0820at144 : fitRange 8 2 0 c0820 144 16 = true := by decide +kernel
theorem verify0820at160 : fitRange 8 2 0 c0820 160 16 = true := by decide +kernel
theorem verify0820at176 : fitRange 8 2 0 c0820 176 16 = true := by decide +kernel
theorem verify0820at192 : fitRange 8 2 0 c0820 192 16 = true := by decide +kernel
theorem verify0820at208 : fitRange 8 2 0 c0820 208 16 = true := by decide +kernel
theorem verify0820at224 : fitRange 8 2 0 c0820 224 16 = true := by decide +kernel
theorem verify0820at240 : fitRange 8 2 0 c0820 240 16 = true := by decide +kernel
theorem verify0820at256 : fitRange 8 2 0 c0820 256 16 = true := by decide +kernel
theorem verify0820at272 : fitRange 8 2 0 c0820 272 16 = true := by decide +kernel
theorem verify0820at288 : fitRange 8 2 0 c0820 288 16 = true := by decide +kernel
theorem verify0820at304 : fitRange 8 2 0 c0820 304 4 = true := by decide +kernel

theorem whole0820 : fitRange 8 2 0 c0820 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0820at0 verify0820at16) (fit_append (x:=16) (y:=16) verify0820at32 verify0820at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0820at64 verify0820at80) (fit_append (x:=16) (y:=16) verify0820at96 verify0820at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0820at128 verify0820at144) (fit_append (x:=16) (y:=16) verify0820at160 verify0820at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0820at192 verify0820at208) (fit_append (x:=16) (y:=16) verify0820at224 verify0820at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0820at256 verify0820at272) (fit_append (x:=16) (y:=4) verify0820at288 verify0820at304)))
theorem count0820 : c0820.length = 308 := by decide +kernel

theorem fitted0820 : Fitted 8 2 0 EdenSix.c0820 := by
  have h : central 8 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 8 2 0 h) safe0820 whole0820 count0820 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0820
#print axioms EdenTri.Raw.fitted0820
