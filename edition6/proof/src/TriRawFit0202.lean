import TriRawFitBridge
import TriRawVerified
import TriRawAt0202
import S6Raw0202

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0202at0 : fitRange 2 0 2 c0202 0 16 = true := by decide +kernel
theorem verify0202at16 : fitRange 2 0 2 c0202 16 16 = true := by decide +kernel
theorem verify0202at32 : fitRange 2 0 2 c0202 32 16 = true := by decide +kernel
theorem verify0202at48 : fitRange 2 0 2 c0202 48 16 = true := by decide +kernel
theorem verify0202at64 : fitRange 2 0 2 c0202 64 16 = true := by decide +kernel
theorem verify0202at80 : fitRange 2 0 2 c0202 80 16 = true := by decide +kernel
theorem verify0202at96 : fitRange 2 0 2 c0202 96 16 = true := by decide +kernel
theorem verify0202at112 : fitRange 2 0 2 c0202 112 16 = true := by decide +kernel
theorem verify0202at128 : fitRange 2 0 2 c0202 128 16 = true := by decide +kernel
theorem verify0202at144 : fitRange 2 0 2 c0202 144 16 = true := by decide +kernel
theorem verify0202at160 : fitRange 2 0 2 c0202 160 16 = true := by decide +kernel
theorem verify0202at176 : fitRange 2 0 2 c0202 176 16 = true := by decide +kernel
theorem verify0202at192 : fitRange 2 0 2 c0202 192 16 = true := by decide +kernel
theorem verify0202at208 : fitRange 2 0 2 c0202 208 16 = true := by decide +kernel
theorem verify0202at224 : fitRange 2 0 2 c0202 224 16 = true := by decide +kernel
theorem verify0202at240 : fitRange 2 0 2 c0202 240 16 = true := by decide +kernel
theorem verify0202at256 : fitRange 2 0 2 c0202 256 16 = true := by decide +kernel
theorem verify0202at272 : fitRange 2 0 2 c0202 272 12 = true := by decide +kernel

theorem whole0202 : fitRange 2 0 2 c0202 0 284 = true :=
  (fit_append (x:=256) (y:=28) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0202at0 verify0202at16) (fit_append (x:=16) (y:=16) verify0202at32 verify0202at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0202at64 verify0202at80) (fit_append (x:=16) (y:=16) verify0202at96 verify0202at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0202at128 verify0202at144) (fit_append (x:=16) (y:=16) verify0202at160 verify0202at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0202at192 verify0202at208) (fit_append (x:=16) (y:=16) verify0202at224 verify0202at240)))) (fit_append (x:=16) (y:=12) verify0202at256 verify0202at272))
theorem count0202 : c0202.length = 284 := by decide +kernel

theorem fitted0202 : Fitted 2 0 2 EdenSix.c0202 := by
  have h : central 2 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 2 0 2 h) safe0202 whole0202 count0202 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0202
#print axioms EdenTri.Raw.fitted0202
