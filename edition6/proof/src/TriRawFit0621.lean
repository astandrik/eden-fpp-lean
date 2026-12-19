import TriRawFitBridge
import TriRawVerified
import TriRawAt0621
import S6Raw0621

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0621at0 : fitRange 6 2 1 c0621 0 16 = true := by decide +kernel
theorem verify0621at16 : fitRange 6 2 1 c0621 16 16 = true := by decide +kernel
theorem verify0621at32 : fitRange 6 2 1 c0621 32 16 = true := by decide +kernel
theorem verify0621at48 : fitRange 6 2 1 c0621 48 16 = true := by decide +kernel
theorem verify0621at64 : fitRange 6 2 1 c0621 64 16 = true := by decide +kernel
theorem verify0621at80 : fitRange 6 2 1 c0621 80 16 = true := by decide +kernel
theorem verify0621at96 : fitRange 6 2 1 c0621 96 16 = true := by decide +kernel
theorem verify0621at112 : fitRange 6 2 1 c0621 112 16 = true := by decide +kernel
theorem verify0621at128 : fitRange 6 2 1 c0621 128 16 = true := by decide +kernel
theorem verify0621at144 : fitRange 6 2 1 c0621 144 16 = true := by decide +kernel
theorem verify0621at160 : fitRange 6 2 1 c0621 160 16 = true := by decide +kernel
theorem verify0621at176 : fitRange 6 2 1 c0621 176 16 = true := by decide +kernel
theorem verify0621at192 : fitRange 6 2 1 c0621 192 16 = true := by decide +kernel
theorem verify0621at208 : fitRange 6 2 1 c0621 208 16 = true := by decide +kernel
theorem verify0621at224 : fitRange 6 2 1 c0621 224 16 = true := by decide +kernel
theorem verify0621at240 : fitRange 6 2 1 c0621 240 16 = true := by decide +kernel
theorem verify0621at256 : fitRange 6 2 1 c0621 256 16 = true := by decide +kernel
theorem verify0621at272 : fitRange 6 2 1 c0621 272 16 = true := by decide +kernel
theorem verify0621at288 : fitRange 6 2 1 c0621 288 12 = true := by decide +kernel

theorem whole0621 : fitRange 6 2 1 c0621 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0621at0 verify0621at16) (fit_append (x:=16) (y:=16) verify0621at32 verify0621at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0621at64 verify0621at80) (fit_append (x:=16) (y:=16) verify0621at96 verify0621at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0621at128 verify0621at144) (fit_append (x:=16) (y:=16) verify0621at160 verify0621at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0621at192 verify0621at208) (fit_append (x:=16) (y:=16) verify0621at224 verify0621at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0621at256 verify0621at272) verify0621at288))
theorem count0621 : c0621.length = 300 := by decide +kernel

theorem fitted0621 : Fitted 6 2 1 EdenSix.c0621 := by
  have h : central 6 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 6 2 1 h) safe0621 whole0621 count0621 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0621
#print axioms EdenTri.Raw.fitted0621
