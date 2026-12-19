import TriRawFitBridge
import TriRawVerified
import TriRawAt0812
import S6Raw0812

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0812at0 : fitRange 8 1 2 c0812 0 16 = true := by decide +kernel
theorem verify0812at16 : fitRange 8 1 2 c0812 16 16 = true := by decide +kernel
theorem verify0812at32 : fitRange 8 1 2 c0812 32 16 = true := by decide +kernel
theorem verify0812at48 : fitRange 8 1 2 c0812 48 16 = true := by decide +kernel
theorem verify0812at64 : fitRange 8 1 2 c0812 64 16 = true := by decide +kernel
theorem verify0812at80 : fitRange 8 1 2 c0812 80 16 = true := by decide +kernel
theorem verify0812at96 : fitRange 8 1 2 c0812 96 16 = true := by decide +kernel
theorem verify0812at112 : fitRange 8 1 2 c0812 112 16 = true := by decide +kernel
theorem verify0812at128 : fitRange 8 1 2 c0812 128 16 = true := by decide +kernel
theorem verify0812at144 : fitRange 8 1 2 c0812 144 16 = true := by decide +kernel
theorem verify0812at160 : fitRange 8 1 2 c0812 160 16 = true := by decide +kernel
theorem verify0812at176 : fitRange 8 1 2 c0812 176 16 = true := by decide +kernel
theorem verify0812at192 : fitRange 8 1 2 c0812 192 16 = true := by decide +kernel
theorem verify0812at208 : fitRange 8 1 2 c0812 208 16 = true := by decide +kernel
theorem verify0812at224 : fitRange 8 1 2 c0812 224 16 = true := by decide +kernel
theorem verify0812at240 : fitRange 8 1 2 c0812 240 16 = true := by decide +kernel
theorem verify0812at256 : fitRange 8 1 2 c0812 256 16 = true := by decide +kernel
theorem verify0812at272 : fitRange 8 1 2 c0812 272 16 = true := by decide +kernel
theorem verify0812at288 : fitRange 8 1 2 c0812 288 16 = true := by decide +kernel
theorem verify0812at304 : fitRange 8 1 2 c0812 304 4 = true := by decide +kernel

theorem whole0812 : fitRange 8 1 2 c0812 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0812at0 verify0812at16) (fit_append (x:=16) (y:=16) verify0812at32 verify0812at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0812at64 verify0812at80) (fit_append (x:=16) (y:=16) verify0812at96 verify0812at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0812at128 verify0812at144) (fit_append (x:=16) (y:=16) verify0812at160 verify0812at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0812at192 verify0812at208) (fit_append (x:=16) (y:=16) verify0812at224 verify0812at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0812at256 verify0812at272) (fit_append (x:=16) (y:=4) verify0812at288 verify0812at304)))
theorem count0812 : c0812.length = 308 := by decide +kernel

theorem fitted0812 : Fitted 8 1 2 EdenSix.c0812 := by
  have h : central 8 1 2 := by unfold central; omega
  exact fitted_of h (exact_all 8 1 2 h) safe0812 whole0812 count0812 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0812
#print axioms EdenTri.Raw.fitted0812
