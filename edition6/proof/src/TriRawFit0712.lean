import TriRawFitBridge
import TriRawVerified
import TriRawAt0712
import S6Raw0712

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0712at0 : fitRange 7 1 2 c0712 0 16 = true := by decide +kernel
theorem verify0712at16 : fitRange 7 1 2 c0712 16 16 = true := by decide +kernel
theorem verify0712at32 : fitRange 7 1 2 c0712 32 16 = true := by decide +kernel
theorem verify0712at48 : fitRange 7 1 2 c0712 48 16 = true := by decide +kernel
theorem verify0712at64 : fitRange 7 1 2 c0712 64 16 = true := by decide +kernel
theorem verify0712at80 : fitRange 7 1 2 c0712 80 16 = true := by decide +kernel
theorem verify0712at96 : fitRange 7 1 2 c0712 96 16 = true := by decide +kernel
theorem verify0712at112 : fitRange 7 1 2 c0712 112 16 = true := by decide +kernel
theorem verify0712at128 : fitRange 7 1 2 c0712 128 16 = true := by decide +kernel
theorem verify0712at144 : fitRange 7 1 2 c0712 144 16 = true := by decide +kernel
theorem verify0712at160 : fitRange 7 1 2 c0712 160 16 = true := by decide +kernel
theorem verify0712at176 : fitRange 7 1 2 c0712 176 16 = true := by decide +kernel
theorem verify0712at192 : fitRange 7 1 2 c0712 192 16 = true := by decide +kernel
theorem verify0712at208 : fitRange 7 1 2 c0712 208 16 = true := by decide +kernel
theorem verify0712at224 : fitRange 7 1 2 c0712 224 16 = true := by decide +kernel
theorem verify0712at240 : fitRange 7 1 2 c0712 240 16 = true := by decide +kernel
theorem verify0712at256 : fitRange 7 1 2 c0712 256 16 = true := by decide +kernel
theorem verify0712at272 : fitRange 7 1 2 c0712 272 16 = true := by decide +kernel
theorem verify0712at288 : fitRange 7 1 2 c0712 288 16 = true := by decide +kernel

theorem whole0712 : fitRange 7 1 2 c0712 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0712at0 verify0712at16) (fit_append (x:=16) (y:=16) verify0712at32 verify0712at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0712at64 verify0712at80) (fit_append (x:=16) (y:=16) verify0712at96 verify0712at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0712at128 verify0712at144) (fit_append (x:=16) (y:=16) verify0712at160 verify0712at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0712at192 verify0712at208) (fit_append (x:=16) (y:=16) verify0712at224 verify0712at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0712at256 verify0712at272) verify0712at288))
theorem count0712 : c0712.length = 304 := by decide +kernel

theorem fitted0712 : Fitted 7 1 2 EdenSix.c0712 := by
  have h : central 7 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 7 1 2 h) safe0712 whole0712 count0712 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0712
#print axioms EdenTri.Raw.fitted0712
