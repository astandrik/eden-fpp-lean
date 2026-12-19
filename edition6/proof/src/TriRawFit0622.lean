import TriRawFitBridge
import TriRawVerified
import TriRawAt0622
import S6Raw0622

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0622at0 : fitRange 6 2 2 c0622 0 16 = true := by decide +kernel
theorem verify0622at16 : fitRange 6 2 2 c0622 16 16 = true := by decide +kernel
theorem verify0622at32 : fitRange 6 2 2 c0622 32 16 = true := by decide +kernel
theorem verify0622at48 : fitRange 6 2 2 c0622 48 16 = true := by decide +kernel
theorem verify0622at64 : fitRange 6 2 2 c0622 64 16 = true := by decide +kernel
theorem verify0622at80 : fitRange 6 2 2 c0622 80 16 = true := by decide +kernel
theorem verify0622at96 : fitRange 6 2 2 c0622 96 16 = true := by decide +kernel
theorem verify0622at112 : fitRange 6 2 2 c0622 112 16 = true := by decide +kernel
theorem verify0622at128 : fitRange 6 2 2 c0622 128 16 = true := by decide +kernel
theorem verify0622at144 : fitRange 6 2 2 c0622 144 16 = true := by decide +kernel
theorem verify0622at160 : fitRange 6 2 2 c0622 160 16 = true := by decide +kernel
theorem verify0622at176 : fitRange 6 2 2 c0622 176 16 = true := by decide +kernel
theorem verify0622at192 : fitRange 6 2 2 c0622 192 16 = true := by decide +kernel
theorem verify0622at208 : fitRange 6 2 2 c0622 208 16 = true := by decide +kernel
theorem verify0622at224 : fitRange 6 2 2 c0622 224 16 = true := by decide +kernel
theorem verify0622at240 : fitRange 6 2 2 c0622 240 16 = true := by decide +kernel
theorem verify0622at256 : fitRange 6 2 2 c0622 256 16 = true := by decide +kernel
theorem verify0622at272 : fitRange 6 2 2 c0622 272 16 = true := by decide +kernel
theorem verify0622at288 : fitRange 6 2 2 c0622 288 12 = true := by decide +kernel

theorem whole0622 : fitRange 6 2 2 c0622 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0622at0 verify0622at16) (fit_append (x:=16) (y:=16) verify0622at32 verify0622at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0622at64 verify0622at80) (fit_append (x:=16) (y:=16) verify0622at96 verify0622at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0622at128 verify0622at144) (fit_append (x:=16) (y:=16) verify0622at160 verify0622at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0622at192 verify0622at208) (fit_append (x:=16) (y:=16) verify0622at224 verify0622at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0622at256 verify0622at272) verify0622at288))
theorem count0622 : c0622.length = 300 := by decide +kernel

theorem fitted0622 : Fitted 6 2 2 EdenSix.c0622 := by
  have h : central 6 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 6 2 2 h) safe0622 whole0622 count0622 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0622
#print axioms EdenTri.Raw.fitted0622
