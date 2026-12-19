import TriRawFitBridge
import TriRawVerified
import TriRawAt1111
import S6Raw1111

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1111at0 : fitRange 11 1 1 c1111 0 16 = true := by decide +kernel
theorem verify1111at16 : fitRange 11 1 1 c1111 16 16 = true := by decide +kernel
theorem verify1111at32 : fitRange 11 1 1 c1111 32 16 = true := by decide +kernel
theorem verify1111at48 : fitRange 11 1 1 c1111 48 16 = true := by decide +kernel
theorem verify1111at64 : fitRange 11 1 1 c1111 64 16 = true := by decide +kernel
theorem verify1111at80 : fitRange 11 1 1 c1111 80 16 = true := by decide +kernel
theorem verify1111at96 : fitRange 11 1 1 c1111 96 16 = true := by decide +kernel
theorem verify1111at112 : fitRange 11 1 1 c1111 112 16 = true := by decide +kernel
theorem verify1111at128 : fitRange 11 1 1 c1111 128 16 = true := by decide +kernel
theorem verify1111at144 : fitRange 11 1 1 c1111 144 16 = true := by decide +kernel
theorem verify1111at160 : fitRange 11 1 1 c1111 160 16 = true := by decide +kernel
theorem verify1111at176 : fitRange 11 1 1 c1111 176 16 = true := by decide +kernel
theorem verify1111at192 : fitRange 11 1 1 c1111 192 16 = true := by decide +kernel
theorem verify1111at208 : fitRange 11 1 1 c1111 208 16 = true := by decide +kernel
theorem verify1111at224 : fitRange 11 1 1 c1111 224 16 = true := by decide +kernel
theorem verify1111at240 : fitRange 11 1 1 c1111 240 16 = true := by decide +kernel
theorem verify1111at256 : fitRange 11 1 1 c1111 256 16 = true := by decide +kernel
theorem verify1111at272 : fitRange 11 1 1 c1111 272 16 = true := by decide +kernel
theorem verify1111at288 : fitRange 11 1 1 c1111 288 16 = true := by decide +kernel
theorem verify1111at304 : fitRange 11 1 1 c1111 304 16 = true := by decide +kernel

theorem whole1111 : fitRange 11 1 1 c1111 0 320 = true :=
  (fit_append (x:=256) (y:=64) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1111at0 verify1111at16) (fit_append (x:=16) (y:=16) verify1111at32 verify1111at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1111at64 verify1111at80) (fit_append (x:=16) (y:=16) verify1111at96 verify1111at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1111at128 verify1111at144) (fit_append (x:=16) (y:=16) verify1111at160 verify1111at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1111at192 verify1111at208) (fit_append (x:=16) (y:=16) verify1111at224 verify1111at240)))) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1111at256 verify1111at272) (fit_append (x:=16) (y:=16) verify1111at288 verify1111at304)))
theorem count1111 : c1111.length = 320 := by decide +kernel

theorem fitted1111 : Fitted 11 1 1 EdenSix.c1111 := by
  have h : central 11 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 11 1 1 h) safe1111 whole1111 count1111 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1111
#print axioms EdenTri.Raw.fitted1111
