import TriRawFitBridge
import TriRawVerified
import TriRawAt0311
import S6Raw0311

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0311at0 : fitRange 3 1 1 c0311 0 16 = true := by decide +kernel
theorem verify0311at16 : fitRange 3 1 1 c0311 16 16 = true := by decide +kernel
theorem verify0311at32 : fitRange 3 1 1 c0311 32 16 = true := by decide +kernel
theorem verify0311at48 : fitRange 3 1 1 c0311 48 16 = true := by decide +kernel
theorem verify0311at64 : fitRange 3 1 1 c0311 64 16 = true := by decide +kernel
theorem verify0311at80 : fitRange 3 1 1 c0311 80 16 = true := by decide +kernel
theorem verify0311at96 : fitRange 3 1 1 c0311 96 16 = true := by decide +kernel
theorem verify0311at112 : fitRange 3 1 1 c0311 112 16 = true := by decide +kernel
theorem verify0311at128 : fitRange 3 1 1 c0311 128 16 = true := by decide +kernel
theorem verify0311at144 : fitRange 3 1 1 c0311 144 16 = true := by decide +kernel
theorem verify0311at160 : fitRange 3 1 1 c0311 160 16 = true := by decide +kernel
theorem verify0311at176 : fitRange 3 1 1 c0311 176 16 = true := by decide +kernel
theorem verify0311at192 : fitRange 3 1 1 c0311 192 16 = true := by decide +kernel
theorem verify0311at208 : fitRange 3 1 1 c0311 208 16 = true := by decide +kernel
theorem verify0311at224 : fitRange 3 1 1 c0311 224 16 = true := by decide +kernel
theorem verify0311at240 : fitRange 3 1 1 c0311 240 16 = true := by decide +kernel
theorem verify0311at256 : fitRange 3 1 1 c0311 256 16 = true := by decide +kernel
theorem verify0311at272 : fitRange 3 1 1 c0311 272 16 = true := by decide +kernel

theorem whole0311 : fitRange 3 1 1 c0311 0 288 = true :=
  (fit_append (x:=256) (y:=32) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0311at0 verify0311at16) (fit_append (x:=16) (y:=16) verify0311at32 verify0311at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0311at64 verify0311at80) (fit_append (x:=16) (y:=16) verify0311at96 verify0311at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0311at128 verify0311at144) (fit_append (x:=16) (y:=16) verify0311at160 verify0311at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0311at192 verify0311at208) (fit_append (x:=16) (y:=16) verify0311at224 verify0311at240)))) (fit_append (x:=16) (y:=16) verify0311at256 verify0311at272))
theorem count0311 : c0311.length = 288 := by decide +kernel

theorem fitted0311 : Fitted 3 1 1 EdenSix.c0311 := by
  have h : central 3 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 3 1 1 h) safe0311 whole0311 count0311 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0311
#print axioms EdenTri.Raw.fitted0311
