import TriRawFitBridge
import TriRawVerified
import TriRawAt0401
import S6Raw0401

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0401at0 : fitRange 4 0 1 c0401 0 16 = true := by decide +kernel
theorem verify0401at16 : fitRange 4 0 1 c0401 16 16 = true := by decide +kernel
theorem verify0401at32 : fitRange 4 0 1 c0401 32 16 = true := by decide +kernel
theorem verify0401at48 : fitRange 4 0 1 c0401 48 16 = true := by decide +kernel
theorem verify0401at64 : fitRange 4 0 1 c0401 64 16 = true := by decide +kernel
theorem verify0401at80 : fitRange 4 0 1 c0401 80 16 = true := by decide +kernel
theorem verify0401at96 : fitRange 4 0 1 c0401 96 16 = true := by decide +kernel
theorem verify0401at112 : fitRange 4 0 1 c0401 112 16 = true := by decide +kernel
theorem verify0401at128 : fitRange 4 0 1 c0401 128 16 = true := by decide +kernel
theorem verify0401at144 : fitRange 4 0 1 c0401 144 16 = true := by decide +kernel
theorem verify0401at160 : fitRange 4 0 1 c0401 160 16 = true := by decide +kernel
theorem verify0401at176 : fitRange 4 0 1 c0401 176 16 = true := by decide +kernel
theorem verify0401at192 : fitRange 4 0 1 c0401 192 16 = true := by decide +kernel
theorem verify0401at208 : fitRange 4 0 1 c0401 208 16 = true := by decide +kernel
theorem verify0401at224 : fitRange 4 0 1 c0401 224 16 = true := by decide +kernel
theorem verify0401at240 : fitRange 4 0 1 c0401 240 16 = true := by decide +kernel
theorem verify0401at256 : fitRange 4 0 1 c0401 256 16 = true := by decide +kernel
theorem verify0401at272 : fitRange 4 0 1 c0401 272 16 = true := by decide +kernel
theorem verify0401at288 : fitRange 4 0 1 c0401 288 4 = true := by decide +kernel

theorem whole0401 : fitRange 4 0 1 c0401 0 292 = true :=
  (fit_append (x:=256) (y:=36) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0401at0 verify0401at16) (fit_append (x:=16) (y:=16) verify0401at32 verify0401at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0401at64 verify0401at80) (fit_append (x:=16) (y:=16) verify0401at96 verify0401at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0401at128 verify0401at144) (fit_append (x:=16) (y:=16) verify0401at160 verify0401at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0401at192 verify0401at208) (fit_append (x:=16) (y:=16) verify0401at224 verify0401at240)))) (fit_append (x:=32) (y:=4) (fit_append (x:=16) (y:=16) verify0401at256 verify0401at272) verify0401at288))
theorem count0401 : c0401.length = 292 := by decide +kernel

theorem fitted0401 : Fitted 4 0 1 EdenSix.c0401 := by
  have h : central 4 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 4 0 1 h) safe0401 whole0401 count0401 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0401
#print axioms EdenTri.Raw.fitted0401
