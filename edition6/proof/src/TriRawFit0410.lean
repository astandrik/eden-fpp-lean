import TriRawFitBridge
import TriRawVerified
import TriRawAt0410
import S6Raw0410

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0410at0 : fitRange 4 1 0 c0410 0 16 = true := by decide +kernel
theorem verify0410at16 : fitRange 4 1 0 c0410 16 16 = true := by decide +kernel
theorem verify0410at32 : fitRange 4 1 0 c0410 32 16 = true := by decide +kernel
theorem verify0410at48 : fitRange 4 1 0 c0410 48 16 = true := by decide +kernel
theorem verify0410at64 : fitRange 4 1 0 c0410 64 16 = true := by decide +kernel
theorem verify0410at80 : fitRange 4 1 0 c0410 80 16 = true := by decide +kernel
theorem verify0410at96 : fitRange 4 1 0 c0410 96 16 = true := by decide +kernel
theorem verify0410at112 : fitRange 4 1 0 c0410 112 16 = true := by decide +kernel
theorem verify0410at128 : fitRange 4 1 0 c0410 128 16 = true := by decide +kernel
theorem verify0410at144 : fitRange 4 1 0 c0410 144 16 = true := by decide +kernel
theorem verify0410at160 : fitRange 4 1 0 c0410 160 16 = true := by decide +kernel
theorem verify0410at176 : fitRange 4 1 0 c0410 176 16 = true := by decide +kernel
theorem verify0410at192 : fitRange 4 1 0 c0410 192 16 = true := by decide +kernel
theorem verify0410at208 : fitRange 4 1 0 c0410 208 16 = true := by decide +kernel
theorem verify0410at224 : fitRange 4 1 0 c0410 224 16 = true := by decide +kernel
theorem verify0410at240 : fitRange 4 1 0 c0410 240 16 = true := by decide +kernel
theorem verify0410at256 : fitRange 4 1 0 c0410 256 16 = true := by decide +kernel
theorem verify0410at272 : fitRange 4 1 0 c0410 272 16 = true := by decide +kernel
theorem verify0410at288 : fitRange 4 1 0 c0410 288 4 = true := by decide +kernel

theorem whole0410 : fitRange 4 1 0 c0410 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0410at0 verify0410at16) (fit_append (x:=16) (y:=16) verify0410at32 verify0410at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0410at64 verify0410at80) (fit_append (x:=16) (y:=16) verify0410at96 verify0410at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0410at128 verify0410at144) (fit_append (x:=16) (y:=16) verify0410at160 verify0410at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0410at192 verify0410at208) (fit_append (x:=16) (y:=16) verify0410at224 verify0410at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0410at256 verify0410at272) verify0410at288))
theorem count0410 : c0410.length = 292 := by decide +kernel

theorem fitted0410 : Fitted 4 1 0 EdenSix.c0410 := by
  have h : central 4 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 4 1 0 h) safe0410 whole0410 count0410 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0410
#print axioms EdenTri.Raw.fitted0410
