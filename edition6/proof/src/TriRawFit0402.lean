import TriRawFitBridge
import TriRawVerified
import TriRawAt0402
import S6Raw0402

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0402at0 : fitRange 4 0 2 c0402 0 16 = true := by decide +kernel
theorem verify0402at16 : fitRange 4 0 2 c0402 16 16 = true := by decide +kernel
theorem verify0402at32 : fitRange 4 0 2 c0402 32 16 = true := by decide +kernel
theorem verify0402at48 : fitRange 4 0 2 c0402 48 16 = true := by decide +kernel
theorem verify0402at64 : fitRange 4 0 2 c0402 64 16 = true := by decide +kernel
theorem verify0402at80 : fitRange 4 0 2 c0402 80 16 = true := by decide +kernel
theorem verify0402at96 : fitRange 4 0 2 c0402 96 16 = true := by decide +kernel
theorem verify0402at112 : fitRange 4 0 2 c0402 112 16 = true := by decide +kernel
theorem verify0402at128 : fitRange 4 0 2 c0402 128 16 = true := by decide +kernel
theorem verify0402at144 : fitRange 4 0 2 c0402 144 16 = true := by decide +kernel
theorem verify0402at160 : fitRange 4 0 2 c0402 160 16 = true := by decide +kernel
theorem verify0402at176 : fitRange 4 0 2 c0402 176 16 = true := by decide +kernel
theorem verify0402at192 : fitRange 4 0 2 c0402 192 16 = true := by decide +kernel
theorem verify0402at208 : fitRange 4 0 2 c0402 208 16 = true := by decide +kernel
theorem verify0402at224 : fitRange 4 0 2 c0402 224 16 = true := by decide +kernel
theorem verify0402at240 : fitRange 4 0 2 c0402 240 16 = true := by decide +kernel
theorem verify0402at256 : fitRange 4 0 2 c0402 256 16 = true := by decide +kernel
theorem verify0402at272 : fitRange 4 0 2 c0402 272 16 = true := by decide +kernel
theorem verify0402at288 : fitRange 4 0 2 c0402 288 4 = true := by decide +kernel

theorem whole0402 : fitRange 4 0 2 c0402 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0402at0 verify0402at16) (fit_append (x:=16) (y:=16) verify0402at32 verify0402at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0402at64 verify0402at80) (fit_append (x:=16) (y:=16) verify0402at96 verify0402at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0402at128 verify0402at144) (fit_append (x:=16) (y:=16) verify0402at160 verify0402at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0402at192 verify0402at208) (fit_append (x:=16) (y:=16) verify0402at224 verify0402at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0402at256 verify0402at272) verify0402at288))
theorem count0402 : c0402.length = 292 := by decide +kernel

theorem fitted0402 : Fitted 4 0 2 EdenSix.c0402 := by
  have h : central 4 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 4 0 2 h) safe0402 whole0402 count0402 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0402
#print axioms EdenTri.Raw.fitted0402
