import TriRawFitBridge
import TriRawVerified
import TriRawAt0801
import S6Raw0801

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0801at0 : fitRange 8 0 1 c0801 0 16 = true := by decide +kernel
theorem verify0801at16 : fitRange 8 0 1 c0801 16 16 = true := by decide +kernel
theorem verify0801at32 : fitRange 8 0 1 c0801 32 16 = true := by decide +kernel
theorem verify0801at48 : fitRange 8 0 1 c0801 48 16 = true := by decide +kernel
theorem verify0801at64 : fitRange 8 0 1 c0801 64 16 = true := by decide +kernel
theorem verify0801at80 : fitRange 8 0 1 c0801 80 16 = true := by decide +kernel
theorem verify0801at96 : fitRange 8 0 1 c0801 96 16 = true := by decide +kernel
theorem verify0801at112 : fitRange 8 0 1 c0801 112 16 = true := by decide +kernel
theorem verify0801at128 : fitRange 8 0 1 c0801 128 16 = true := by decide +kernel
theorem verify0801at144 : fitRange 8 0 1 c0801 144 16 = true := by decide +kernel
theorem verify0801at160 : fitRange 8 0 1 c0801 160 16 = true := by decide +kernel
theorem verify0801at176 : fitRange 8 0 1 c0801 176 16 = true := by decide +kernel
theorem verify0801at192 : fitRange 8 0 1 c0801 192 16 = true := by decide +kernel
theorem verify0801at208 : fitRange 8 0 1 c0801 208 16 = true := by decide +kernel
theorem verify0801at224 : fitRange 8 0 1 c0801 224 16 = true := by decide +kernel
theorem verify0801at240 : fitRange 8 0 1 c0801 240 16 = true := by decide +kernel
theorem verify0801at256 : fitRange 8 0 1 c0801 256 16 = true := by decide +kernel
theorem verify0801at272 : fitRange 8 0 1 c0801 272 16 = true := by decide +kernel
theorem verify0801at288 : fitRange 8 0 1 c0801 288 16 = true := by decide +kernel
theorem verify0801at304 : fitRange 8 0 1 c0801 304 4 = true := by decide +kernel

theorem whole0801 : fitRange 8 0 1 c0801 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0801at0 verify0801at16) (fit_append (x:=16) (y:=16) verify0801at32 verify0801at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0801at64 verify0801at80) (fit_append (x:=16) (y:=16) verify0801at96 verify0801at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0801at128 verify0801at144) (fit_append (x:=16) (y:=16) verify0801at160 verify0801at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0801at192 verify0801at208) (fit_append (x:=16) (y:=16) verify0801at224 verify0801at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0801at256 verify0801at272) (fit_append (x:=16) (y:=4) verify0801at288 verify0801at304)))
theorem count0801 : c0801.length = 308 := by decide +kernel

theorem fitted0801 : Fitted 8 0 1 EdenSix.c0801 := by
  have h : central 8 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 8 0 1 h) safe0801 whole0801 count0801 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0801
#print axioms EdenTri.Raw.fitted0801
