import TriRawFitBridge
import TriRawVerified
import TriRawAt0611
import S6Raw0611

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0611at0 : fitRange 6 1 1 c0611 0 16 = true := by decide +kernel
theorem verify0611at16 : fitRange 6 1 1 c0611 16 16 = true := by decide +kernel
theorem verify0611at32 : fitRange 6 1 1 c0611 32 16 = true := by decide +kernel
theorem verify0611at48 : fitRange 6 1 1 c0611 48 16 = true := by decide +kernel
theorem verify0611at64 : fitRange 6 1 1 c0611 64 16 = true := by decide +kernel
theorem verify0611at80 : fitRange 6 1 1 c0611 80 16 = true := by decide +kernel
theorem verify0611at96 : fitRange 6 1 1 c0611 96 16 = true := by decide +kernel
theorem verify0611at112 : fitRange 6 1 1 c0611 112 16 = true := by decide +kernel
theorem verify0611at128 : fitRange 6 1 1 c0611 128 16 = true := by decide +kernel
theorem verify0611at144 : fitRange 6 1 1 c0611 144 16 = true := by decide +kernel
theorem verify0611at160 : fitRange 6 1 1 c0611 160 16 = true := by decide +kernel
theorem verify0611at176 : fitRange 6 1 1 c0611 176 16 = true := by decide +kernel
theorem verify0611at192 : fitRange 6 1 1 c0611 192 16 = true := by decide +kernel
theorem verify0611at208 : fitRange 6 1 1 c0611 208 16 = true := by decide +kernel
theorem verify0611at224 : fitRange 6 1 1 c0611 224 16 = true := by decide +kernel
theorem verify0611at240 : fitRange 6 1 1 c0611 240 16 = true := by decide +kernel
theorem verify0611at256 : fitRange 6 1 1 c0611 256 16 = true := by decide +kernel
theorem verify0611at272 : fitRange 6 1 1 c0611 272 16 = true := by decide +kernel
theorem verify0611at288 : fitRange 6 1 1 c0611 288 12 = true := by decide +kernel

theorem whole0611 : fitRange 6 1 1 c0611 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0611at0 verify0611at16) (fit_append (x:=16) (y:=16) verify0611at32 verify0611at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0611at64 verify0611at80) (fit_append (x:=16) (y:=16) verify0611at96 verify0611at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0611at128 verify0611at144) (fit_append (x:=16) (y:=16) verify0611at160 verify0611at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0611at192 verify0611at208) (fit_append (x:=16) (y:=16) verify0611at224 verify0611at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0611at256 verify0611at272) verify0611at288))
theorem count0611 : c0611.length = 300 := by decide +kernel

theorem fitted0611 : Fitted 6 1 1 EdenSix.c0611 := by
  have h : central 6 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 6 1 1 h) safe0611 whole0611 count0611 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0611
#print axioms EdenTri.Raw.fitted0611
