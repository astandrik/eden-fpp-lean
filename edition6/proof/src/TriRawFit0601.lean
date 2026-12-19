import TriRawFitBridge
import TriRawVerified
import TriRawAt0601
import S6Raw0601

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0601at0 : fitRange 6 0 1 c0601 0 16 = true := by decide +kernel
theorem verify0601at16 : fitRange 6 0 1 c0601 16 16 = true := by decide +kernel
theorem verify0601at32 : fitRange 6 0 1 c0601 32 16 = true := by decide +kernel
theorem verify0601at48 : fitRange 6 0 1 c0601 48 16 = true := by decide +kernel
theorem verify0601at64 : fitRange 6 0 1 c0601 64 16 = true := by decide +kernel
theorem verify0601at80 : fitRange 6 0 1 c0601 80 16 = true := by decide +kernel
theorem verify0601at96 : fitRange 6 0 1 c0601 96 16 = true := by decide +kernel
theorem verify0601at112 : fitRange 6 0 1 c0601 112 16 = true := by decide +kernel
theorem verify0601at128 : fitRange 6 0 1 c0601 128 16 = true := by decide +kernel
theorem verify0601at144 : fitRange 6 0 1 c0601 144 16 = true := by decide +kernel
theorem verify0601at160 : fitRange 6 0 1 c0601 160 16 = true := by decide +kernel
theorem verify0601at176 : fitRange 6 0 1 c0601 176 16 = true := by decide +kernel
theorem verify0601at192 : fitRange 6 0 1 c0601 192 16 = true := by decide +kernel
theorem verify0601at208 : fitRange 6 0 1 c0601 208 16 = true := by decide +kernel
theorem verify0601at224 : fitRange 6 0 1 c0601 224 16 = true := by decide +kernel
theorem verify0601at240 : fitRange 6 0 1 c0601 240 16 = true := by decide +kernel
theorem verify0601at256 : fitRange 6 0 1 c0601 256 16 = true := by decide +kernel
theorem verify0601at272 : fitRange 6 0 1 c0601 272 16 = true := by decide +kernel
theorem verify0601at288 : fitRange 6 0 1 c0601 288 12 = true := by decide +kernel

theorem whole0601 : fitRange 6 0 1 c0601 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0601at0 verify0601at16) (fit_append (x:=16) (y:=16) verify0601at32 verify0601at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0601at64 verify0601at80) (fit_append (x:=16) (y:=16) verify0601at96 verify0601at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0601at128 verify0601at144) (fit_append (x:=16) (y:=16) verify0601at160 verify0601at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0601at192 verify0601at208) (fit_append (x:=16) (y:=16) verify0601at224 verify0601at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0601at256 verify0601at272) verify0601at288))
theorem count0601 : c0601.length = 300 := by decide +kernel

theorem fitted0601 : Fitted 6 0 1 EdenSix.c0601 := by
  have h : central 6 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 6 0 1 h) safe0601 whole0601 count0601 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0601
#print axioms EdenTri.Raw.fitted0601
