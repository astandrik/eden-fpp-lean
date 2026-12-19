import TriRawFitBridge
import TriRawVerified
import TriRawAt0910
import S6Raw0910

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0910at0 : fitRange 9 1 0 c0910 0 16 = true := by decide +kernel
theorem verify0910at16 : fitRange 9 1 0 c0910 16 16 = true := by decide +kernel
theorem verify0910at32 : fitRange 9 1 0 c0910 32 16 = true := by decide +kernel
theorem verify0910at48 : fitRange 9 1 0 c0910 48 16 = true := by decide +kernel
theorem verify0910at64 : fitRange 9 1 0 c0910 64 16 = true := by decide +kernel
theorem verify0910at80 : fitRange 9 1 0 c0910 80 16 = true := by decide +kernel
theorem verify0910at96 : fitRange 9 1 0 c0910 96 16 = true := by decide +kernel
theorem verify0910at112 : fitRange 9 1 0 c0910 112 16 = true := by decide +kernel
theorem verify0910at128 : fitRange 9 1 0 c0910 128 16 = true := by decide +kernel
theorem verify0910at144 : fitRange 9 1 0 c0910 144 16 = true := by decide +kernel
theorem verify0910at160 : fitRange 9 1 0 c0910 160 16 = true := by decide +kernel
theorem verify0910at176 : fitRange 9 1 0 c0910 176 16 = true := by decide +kernel
theorem verify0910at192 : fitRange 9 1 0 c0910 192 16 = true := by decide +kernel
theorem verify0910at208 : fitRange 9 1 0 c0910 208 16 = true := by decide +kernel
theorem verify0910at224 : fitRange 9 1 0 c0910 224 16 = true := by decide +kernel
theorem verify0910at240 : fitRange 9 1 0 c0910 240 16 = true := by decide +kernel
theorem verify0910at256 : fitRange 9 1 0 c0910 256 16 = true := by decide +kernel
theorem verify0910at272 : fitRange 9 1 0 c0910 272 16 = true := by decide +kernel
theorem verify0910at288 : fitRange 9 1 0 c0910 288 16 = true := by decide +kernel
theorem verify0910at304 : fitRange 9 1 0 c0910 304 8 = true := by decide +kernel

theorem whole0910 : fitRange 9 1 0 c0910 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0910at0 verify0910at16) (fit_append (x:=16) (y:=16) verify0910at32 verify0910at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0910at64 verify0910at80) (fit_append (x:=16) (y:=16) verify0910at96 verify0910at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0910at128 verify0910at144) (fit_append (x:=16) (y:=16) verify0910at160 verify0910at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0910at192 verify0910at208) (fit_append (x:=16) (y:=16) verify0910at224 verify0910at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0910at256 verify0910at272) (fit_append (x:=16) (y:=8) verify0910at288 verify0910at304)))
theorem count0910 : c0910.length = 312 := by decide +kernel

theorem fitted0910 : Fitted 9 1 0 EdenSix.c0910 := by
  have h : central 9 1 0 := by unfold central; omega
  exact fitted_of h (exact_all 9 1 0 h) safe0910 whole0910 count0910 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0910
#print axioms EdenTri.Raw.fitted0910
