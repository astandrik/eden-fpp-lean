import TriRawFitBridge
import TriRawVerified
import TriRawAt0702
import S6Raw0702

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0702at0 : fitRange 7 0 2 c0702 0 16 = true := by decide +kernel
theorem verify0702at16 : fitRange 7 0 2 c0702 16 16 = true := by decide +kernel
theorem verify0702at32 : fitRange 7 0 2 c0702 32 16 = true := by decide +kernel
theorem verify0702at48 : fitRange 7 0 2 c0702 48 16 = true := by decide +kernel
theorem verify0702at64 : fitRange 7 0 2 c0702 64 16 = true := by decide +kernel
theorem verify0702at80 : fitRange 7 0 2 c0702 80 16 = true := by decide +kernel
theorem verify0702at96 : fitRange 7 0 2 c0702 96 16 = true := by decide +kernel
theorem verify0702at112 : fitRange 7 0 2 c0702 112 16 = true := by decide +kernel
theorem verify0702at128 : fitRange 7 0 2 c0702 128 16 = true := by decide +kernel
theorem verify0702at144 : fitRange 7 0 2 c0702 144 16 = true := by decide +kernel
theorem verify0702at160 : fitRange 7 0 2 c0702 160 16 = true := by decide +kernel
theorem verify0702at176 : fitRange 7 0 2 c0702 176 16 = true := by decide +kernel
theorem verify0702at192 : fitRange 7 0 2 c0702 192 16 = true := by decide +kernel
theorem verify0702at208 : fitRange 7 0 2 c0702 208 16 = true := by decide +kernel
theorem verify0702at224 : fitRange 7 0 2 c0702 224 16 = true := by decide +kernel
theorem verify0702at240 : fitRange 7 0 2 c0702 240 16 = true := by decide +kernel
theorem verify0702at256 : fitRange 7 0 2 c0702 256 16 = true := by decide +kernel
theorem verify0702at272 : fitRange 7 0 2 c0702 272 16 = true := by decide +kernel
theorem verify0702at288 : fitRange 7 0 2 c0702 288 16 = true := by decide +kernel

theorem whole0702 : fitRange 7 0 2 c0702 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0702at0 verify0702at16) (fit_append (x:=16) (y:=16) verify0702at32 verify0702at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0702at64 verify0702at80) (fit_append (x:=16) (y:=16) verify0702at96 verify0702at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0702at128 verify0702at144) (fit_append (x:=16) (y:=16) verify0702at160 verify0702at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0702at192 verify0702at208) (fit_append (x:=16) (y:=16) verify0702at224 verify0702at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0702at256 verify0702at272) verify0702at288))
theorem count0702 : c0702.length = 304 := by decide +kernel

theorem fitted0702 : Fitted 7 0 2 EdenSix.c0702 := by
  have h : central 7 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 7 0 2 h) safe0702 whole0702 count0702 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0702
#print axioms EdenTri.Raw.fitted0702
