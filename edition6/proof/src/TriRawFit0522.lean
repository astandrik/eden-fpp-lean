import TriRawFitBridge
import TriRawVerified
import TriRawAt0522
import S6Raw0522

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0522at0 : fitRange 5 2 2 c0522 0 16 = true := by decide +kernel
theorem verify0522at16 : fitRange 5 2 2 c0522 16 16 = true := by decide +kernel
theorem verify0522at32 : fitRange 5 2 2 c0522 32 16 = true := by decide +kernel
theorem verify0522at48 : fitRange 5 2 2 c0522 48 16 = true := by decide +kernel
theorem verify0522at64 : fitRange 5 2 2 c0522 64 16 = true := by decide +kernel
theorem verify0522at80 : fitRange 5 2 2 c0522 80 16 = true := by decide +kernel
theorem verify0522at96 : fitRange 5 2 2 c0522 96 16 = true := by decide +kernel
theorem verify0522at112 : fitRange 5 2 2 c0522 112 16 = true := by decide +kernel
theorem verify0522at128 : fitRange 5 2 2 c0522 128 16 = true := by decide +kernel
theorem verify0522at144 : fitRange 5 2 2 c0522 144 16 = true := by decide +kernel
theorem verify0522at160 : fitRange 5 2 2 c0522 160 16 = true := by decide +kernel
theorem verify0522at176 : fitRange 5 2 2 c0522 176 16 = true := by decide +kernel
theorem verify0522at192 : fitRange 5 2 2 c0522 192 16 = true := by decide +kernel
theorem verify0522at208 : fitRange 5 2 2 c0522 208 16 = true := by decide +kernel
theorem verify0522at224 : fitRange 5 2 2 c0522 224 16 = true := by decide +kernel
theorem verify0522at240 : fitRange 5 2 2 c0522 240 16 = true := by decide +kernel
theorem verify0522at256 : fitRange 5 2 2 c0522 256 16 = true := by decide +kernel
theorem verify0522at272 : fitRange 5 2 2 c0522 272 16 = true := by decide +kernel
theorem verify0522at288 : fitRange 5 2 2 c0522 288 8 = true := by decide +kernel

theorem whole0522 : fitRange 5 2 2 c0522 0 296 = true :=
  (fit_append (x:=256) (y:=40) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0522at0 verify0522at16) (fit_append (x:=16) (y:=16) verify0522at32 verify0522at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0522at64 verify0522at80) (fit_append (x:=16) (y:=16) verify0522at96 verify0522at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0522at128 verify0522at144) (fit_append (x:=16) (y:=16) verify0522at160 verify0522at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0522at192 verify0522at208) (fit_append (x:=16) (y:=16) verify0522at224 verify0522at240)))) (fit_append (x:=32) (y:=8) (fit_append (x:=16) (y:=16) verify0522at256 verify0522at272) verify0522at288))
theorem count0522 : c0522.length = 296 := by decide +kernel

theorem fitted0522 : Fitted 5 2 2 EdenSix.c0522 := by
  have h : central 5 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 5 2 2 h) safe0522 whole0522 count0522 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0522
#print axioms EdenTri.Raw.fitted0522
