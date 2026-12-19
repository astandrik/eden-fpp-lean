import TriRawFitBridge
import TriRawVerified
import TriRawAt0720
import S6Raw0720

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0720at0 : fitRange 7 2 0 c0720 0 16 = true := by decide +kernel
theorem verify0720at16 : fitRange 7 2 0 c0720 16 16 = true := by decide +kernel
theorem verify0720at32 : fitRange 7 2 0 c0720 32 16 = true := by decide +kernel
theorem verify0720at48 : fitRange 7 2 0 c0720 48 16 = true := by decide +kernel
theorem verify0720at64 : fitRange 7 2 0 c0720 64 16 = true := by decide +kernel
theorem verify0720at80 : fitRange 7 2 0 c0720 80 16 = true := by decide +kernel
theorem verify0720at96 : fitRange 7 2 0 c0720 96 16 = true := by decide +kernel
theorem verify0720at112 : fitRange 7 2 0 c0720 112 16 = true := by decide +kernel
theorem verify0720at128 : fitRange 7 2 0 c0720 128 16 = true := by decide +kernel
theorem verify0720at144 : fitRange 7 2 0 c0720 144 16 = true := by decide +kernel
theorem verify0720at160 : fitRange 7 2 0 c0720 160 16 = true := by decide +kernel
theorem verify0720at176 : fitRange 7 2 0 c0720 176 16 = true := by decide +kernel
theorem verify0720at192 : fitRange 7 2 0 c0720 192 16 = true := by decide +kernel
theorem verify0720at208 : fitRange 7 2 0 c0720 208 16 = true := by decide +kernel
theorem verify0720at224 : fitRange 7 2 0 c0720 224 16 = true := by decide +kernel
theorem verify0720at240 : fitRange 7 2 0 c0720 240 16 = true := by decide +kernel
theorem verify0720at256 : fitRange 7 2 0 c0720 256 16 = true := by decide +kernel
theorem verify0720at272 : fitRange 7 2 0 c0720 272 16 = true := by decide +kernel
theorem verify0720at288 : fitRange 7 2 0 c0720 288 16 = true := by decide +kernel

theorem whole0720 : fitRange 7 2 0 c0720 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0720at0 verify0720at16) (fit_append (x:=16) (y:=16) verify0720at32 verify0720at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0720at64 verify0720at80) (fit_append (x:=16) (y:=16) verify0720at96 verify0720at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0720at128 verify0720at144) (fit_append (x:=16) (y:=16) verify0720at160 verify0720at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0720at192 verify0720at208) (fit_append (x:=16) (y:=16) verify0720at224 verify0720at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0720at256 verify0720at272) verify0720at288))
theorem count0720 : c0720.length = 304 := by decide +kernel

theorem fitted0720 : Fitted 7 2 0 EdenSix.c0720 := by
  have h : central 7 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 7 2 0 h) safe0720 whole0720 count0720 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0720
#print axioms EdenTri.Raw.fitted0720
