import TriRawFitBridge
import TriRawVerified
import TriRawAt0911
import S6Raw0911

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0911at0 : fitRange 9 1 1 c0911 0 16 = true := by decide +kernel
theorem verify0911at16 : fitRange 9 1 1 c0911 16 16 = true := by decide +kernel
theorem verify0911at32 : fitRange 9 1 1 c0911 32 16 = true := by decide +kernel
theorem verify0911at48 : fitRange 9 1 1 c0911 48 16 = true := by decide +kernel
theorem verify0911at64 : fitRange 9 1 1 c0911 64 16 = true := by decide +kernel
theorem verify0911at80 : fitRange 9 1 1 c0911 80 16 = true := by decide +kernel
theorem verify0911at96 : fitRange 9 1 1 c0911 96 16 = true := by decide +kernel
theorem verify0911at112 : fitRange 9 1 1 c0911 112 16 = true := by decide +kernel
theorem verify0911at128 : fitRange 9 1 1 c0911 128 16 = true := by decide +kernel
theorem verify0911at144 : fitRange 9 1 1 c0911 144 16 = true := by decide +kernel
theorem verify0911at160 : fitRange 9 1 1 c0911 160 16 = true := by decide +kernel
theorem verify0911at176 : fitRange 9 1 1 c0911 176 16 = true := by decide +kernel
theorem verify0911at192 : fitRange 9 1 1 c0911 192 16 = true := by decide +kernel
theorem verify0911at208 : fitRange 9 1 1 c0911 208 16 = true := by decide +kernel
theorem verify0911at224 : fitRange 9 1 1 c0911 224 16 = true := by decide +kernel
theorem verify0911at240 : fitRange 9 1 1 c0911 240 16 = true := by decide +kernel
theorem verify0911at256 : fitRange 9 1 1 c0911 256 16 = true := by decide +kernel
theorem verify0911at272 : fitRange 9 1 1 c0911 272 16 = true := by decide +kernel
theorem verify0911at288 : fitRange 9 1 1 c0911 288 16 = true := by decide +kernel
theorem verify0911at304 : fitRange 9 1 1 c0911 304 8 = true := by decide +kernel

theorem whole0911 : fitRange 9 1 1 c0911 0 312 = true :=
  (fit_append (x:=256) (y:=56) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0911at0 verify0911at16) (fit_append (x:=16) (y:=16) verify0911at32 verify0911at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0911at64 verify0911at80) (fit_append (x:=16) (y:=16) verify0911at96 verify0911at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0911at128 verify0911at144) (fit_append (x:=16) (y:=16) verify0911at160 verify0911at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0911at192 verify0911at208) (fit_append (x:=16) (y:=16) verify0911at224 verify0911at240)))) (fit_append (x:=32) (y:=24) (fit_append (x:=16) (y:=16) verify0911at256 verify0911at272) (fit_append (x:=16) (y:=8) verify0911at288 verify0911at304)))
theorem count0911 : c0911.length = 312 := by decide +kernel

theorem fitted0911 : Fitted 9 1 1 EdenSix.c0911 := by
  have h : central 9 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 9 1 1 h) safe0911 whole0911 count0911 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0911
#print axioms EdenTri.Raw.fitted0911
