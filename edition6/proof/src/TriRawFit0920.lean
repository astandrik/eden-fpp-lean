import TriRawFitBridge
import TriRawVerified
import TriRawAt0920
import S6Raw0920

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0920at0 : fitRange 9 2 0 c0920 0 16 = true := by decide +kernel
theorem verify0920at16 : fitRange 9 2 0 c0920 16 16 = true := by decide +kernel
theorem verify0920at32 : fitRange 9 2 0 c0920 32 16 = true := by decide +kernel
theorem verify0920at48 : fitRange 9 2 0 c0920 48 16 = true := by decide +kernel
theorem verify0920at64 : fitRange 9 2 0 c0920 64 16 = true := by decide +kernel
theorem verify0920at80 : fitRange 9 2 0 c0920 80 16 = true := by decide +kernel
theorem verify0920at96 : fitRange 9 2 0 c0920 96 16 = true := by decide +kernel
theorem verify0920at112 : fitRange 9 2 0 c0920 112 16 = true := by decide +kernel
theorem verify0920at128 : fitRange 9 2 0 c0920 128 16 = true := by decide +kernel
theorem verify0920at144 : fitRange 9 2 0 c0920 144 16 = true := by decide +kernel
theorem verify0920at160 : fitRange 9 2 0 c0920 160 16 = true := by decide +kernel
theorem verify0920at176 : fitRange 9 2 0 c0920 176 16 = true := by decide +kernel
theorem verify0920at192 : fitRange 9 2 0 c0920 192 16 = true := by decide +kernel
theorem verify0920at208 : fitRange 9 2 0 c0920 208 16 = true := by decide +kernel
theorem verify0920at224 : fitRange 9 2 0 c0920 224 16 = true := by decide +kernel
theorem verify0920at240 : fitRange 9 2 0 c0920 240 16 = true := by decide +kernel
theorem verify0920at256 : fitRange 9 2 0 c0920 256 16 = true := by decide +kernel
theorem verify0920at272 : fitRange 9 2 0 c0920 272 16 = true := by decide +kernel
theorem verify0920at288 : fitRange 9 2 0 c0920 288 16 = true := by decide +kernel
theorem verify0920at304 : fitRange 9 2 0 c0920 304 8 = true := by decide +kernel

theorem whole0920 : fitRange 9 2 0 c0920 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0920at0 verify0920at16) (fit_append (x:=16) (y:=16) verify0920at32 verify0920at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0920at64 verify0920at80) (fit_append (x:=16) (y:=16) verify0920at96 verify0920at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0920at128 verify0920at144) (fit_append (x:=16) (y:=16) verify0920at160 verify0920at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0920at192 verify0920at208) (fit_append (x:=16) (y:=16) verify0920at224 verify0920at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0920at256 verify0920at272) (fit_append (x:=16) (y:=8) verify0920at288 verify0920at304)))
theorem count0920 : c0920.length = 312 := by decide +kernel

theorem fitted0920 : Fitted 9 2 0 EdenSix.c0920 := by
  have h : central 9 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 9 2 0 h) safe0920 whole0920 count0920 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0920
#print axioms EdenTri.Raw.fitted0920
