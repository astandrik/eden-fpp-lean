import TriRawFitBridge
import TriRawVerified
import TriRawAt0602
import S6Raw0602

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0602at0 : fitRange 6 0 2 c0602 0 16 = true := by decide +kernel
theorem verify0602at16 : fitRange 6 0 2 c0602 16 16 = true := by decide +kernel
theorem verify0602at32 : fitRange 6 0 2 c0602 32 16 = true := by decide +kernel
theorem verify0602at48 : fitRange 6 0 2 c0602 48 16 = true := by decide +kernel
theorem verify0602at64 : fitRange 6 0 2 c0602 64 16 = true := by decide +kernel
theorem verify0602at80 : fitRange 6 0 2 c0602 80 16 = true := by decide +kernel
theorem verify0602at96 : fitRange 6 0 2 c0602 96 16 = true := by decide +kernel
theorem verify0602at112 : fitRange 6 0 2 c0602 112 16 = true := by decide +kernel
theorem verify0602at128 : fitRange 6 0 2 c0602 128 16 = true := by decide +kernel
theorem verify0602at144 : fitRange 6 0 2 c0602 144 16 = true := by decide +kernel
theorem verify0602at160 : fitRange 6 0 2 c0602 160 16 = true := by decide +kernel
theorem verify0602at176 : fitRange 6 0 2 c0602 176 16 = true := by decide +kernel
theorem verify0602at192 : fitRange 6 0 2 c0602 192 16 = true := by decide +kernel
theorem verify0602at208 : fitRange 6 0 2 c0602 208 16 = true := by decide +kernel
theorem verify0602at224 : fitRange 6 0 2 c0602 224 16 = true := by decide +kernel
theorem verify0602at240 : fitRange 6 0 2 c0602 240 16 = true := by decide +kernel
theorem verify0602at256 : fitRange 6 0 2 c0602 256 16 = true := by decide +kernel
theorem verify0602at272 : fitRange 6 0 2 c0602 272 16 = true := by decide +kernel
theorem verify0602at288 : fitRange 6 0 2 c0602 288 12 = true := by decide +kernel

theorem whole0602 : fitRange 6 0 2 c0602 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0602at0 verify0602at16) (fit_append (x:=16) (y:=16) verify0602at32 verify0602at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0602at64 verify0602at80) (fit_append (x:=16) (y:=16) verify0602at96 verify0602at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0602at128 verify0602at144) (fit_append (x:=16) (y:=16) verify0602at160 verify0602at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0602at192 verify0602at208) (fit_append (x:=16) (y:=16) verify0602at224 verify0602at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0602at256 verify0602at272) verify0602at288))
theorem count0602 : c0602.length = 300 := by decide +kernel

theorem fitted0602 : Fitted 6 0 2 EdenSix.c0602 := by
  have h : central 6 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 6 0 2 h) safe0602 whole0602 count0602 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0602
#print axioms EdenTri.Raw.fitted0602
