import TriRawFitBridge
import TriRawVerified
import TriRawAt0921
import S6Raw0921

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0921at0 : fitRange 9 2 1 c0921 0 16 = true := by decide +kernel
theorem verify0921at16 : fitRange 9 2 1 c0921 16 16 = true := by decide +kernel
theorem verify0921at32 : fitRange 9 2 1 c0921 32 16 = true := by decide +kernel
theorem verify0921at48 : fitRange 9 2 1 c0921 48 16 = true := by decide +kernel
theorem verify0921at64 : fitRange 9 2 1 c0921 64 16 = true := by decide +kernel
theorem verify0921at80 : fitRange 9 2 1 c0921 80 16 = true := by decide +kernel
theorem verify0921at96 : fitRange 9 2 1 c0921 96 16 = true := by decide +kernel
theorem verify0921at112 : fitRange 9 2 1 c0921 112 16 = true := by decide +kernel
theorem verify0921at128 : fitRange 9 2 1 c0921 128 16 = true := by decide +kernel
theorem verify0921at144 : fitRange 9 2 1 c0921 144 16 = true := by decide +kernel
theorem verify0921at160 : fitRange 9 2 1 c0921 160 16 = true := by decide +kernel
theorem verify0921at176 : fitRange 9 2 1 c0921 176 16 = true := by decide +kernel
theorem verify0921at192 : fitRange 9 2 1 c0921 192 16 = true := by decide +kernel
theorem verify0921at208 : fitRange 9 2 1 c0921 208 16 = true := by decide +kernel
theorem verify0921at224 : fitRange 9 2 1 c0921 224 16 = true := by decide +kernel
theorem verify0921at240 : fitRange 9 2 1 c0921 240 16 = true := by decide +kernel
theorem verify0921at256 : fitRange 9 2 1 c0921 256 16 = true := by decide +kernel
theorem verify0921at272 : fitRange 9 2 1 c0921 272 16 = true := by decide +kernel
theorem verify0921at288 : fitRange 9 2 1 c0921 288 16 = true := by decide +kernel
theorem verify0921at304 : fitRange 9 2 1 c0921 304 8 = true := by decide +kernel

theorem whole0921 : fitRange 9 2 1 c0921 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0921at0 verify0921at16) (fit_append (x:=16) (y:=16) verify0921at32 verify0921at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0921at64 verify0921at80) (fit_append (x:=16) (y:=16) verify0921at96 verify0921at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0921at128 verify0921at144) (fit_append (x:=16) (y:=16) verify0921at160 verify0921at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0921at192 verify0921at208) (fit_append (x:=16) (y:=16) verify0921at224 verify0921at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0921at256 verify0921at272) (fit_append (x:=16) (y:=8) verify0921at288 verify0921at304)))
theorem count0921 : c0921.length = 312 := by decide +kernel

theorem fitted0921 : Fitted 9 2 1 EdenSix.c0921 := by
  have h : central 9 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 9 2 1 h) safe0921 whole0921 count0921 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0921
#print axioms EdenTri.Raw.fitted0921
