import TriRawFitBridge
import TriRawVerified
import TriRawAt0902
import S6Raw0902

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0902at0 : fitRange 9 0 2 c0902 0 16 = true := by decide +kernel
theorem verify0902at16 : fitRange 9 0 2 c0902 16 16 = true := by decide +kernel
theorem verify0902at32 : fitRange 9 0 2 c0902 32 16 = true := by decide +kernel
theorem verify0902at48 : fitRange 9 0 2 c0902 48 16 = true := by decide +kernel
theorem verify0902at64 : fitRange 9 0 2 c0902 64 16 = true := by decide +kernel
theorem verify0902at80 : fitRange 9 0 2 c0902 80 16 = true := by decide +kernel
theorem verify0902at96 : fitRange 9 0 2 c0902 96 16 = true := by decide +kernel
theorem verify0902at112 : fitRange 9 0 2 c0902 112 16 = true := by decide +kernel
theorem verify0902at128 : fitRange 9 0 2 c0902 128 16 = true := by decide +kernel
theorem verify0902at144 : fitRange 9 0 2 c0902 144 16 = true := by decide +kernel
theorem verify0902at160 : fitRange 9 0 2 c0902 160 16 = true := by decide +kernel
theorem verify0902at176 : fitRange 9 0 2 c0902 176 16 = true := by decide +kernel
theorem verify0902at192 : fitRange 9 0 2 c0902 192 16 = true := by decide +kernel
theorem verify0902at208 : fitRange 9 0 2 c0902 208 16 = true := by decide +kernel
theorem verify0902at224 : fitRange 9 0 2 c0902 224 16 = true := by decide +kernel
theorem verify0902at240 : fitRange 9 0 2 c0902 240 16 = true := by decide +kernel
theorem verify0902at256 : fitRange 9 0 2 c0902 256 16 = true := by decide +kernel
theorem verify0902at272 : fitRange 9 0 2 c0902 272 16 = true := by decide +kernel
theorem verify0902at288 : fitRange 9 0 2 c0902 288 16 = true := by decide +kernel
theorem verify0902at304 : fitRange 9 0 2 c0902 304 8 = true := by decide +kernel

theorem whole0902 : fitRange 9 0 2 c0902 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0902at0 verify0902at16) (fit_append (x:=16) (y:=16) verify0902at32 verify0902at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0902at64 verify0902at80) (fit_append (x:=16) (y:=16) verify0902at96 verify0902at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0902at128 verify0902at144) (fit_append (x:=16) (y:=16) verify0902at160 verify0902at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0902at192 verify0902at208) (fit_append (x:=16) (y:=16) verify0902at224 verify0902at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0902at256 verify0902at272) (fit_append (x:=16) (y:=8) verify0902at288 verify0902at304)))
theorem count0902 : c0902.length = 312 := by decide +kernel

theorem fitted0902 : Fitted 9 0 2 EdenSix.c0902 := by
  have h : central 9 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 9 0 2 h) safe0902 whole0902 count0902 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0902
#print axioms EdenTri.Raw.fitted0902
