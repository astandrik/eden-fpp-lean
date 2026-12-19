import TriRawFitBridge
import TriRawVerified
import TriRawAt1401
import S6Raw1401

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1401at0 : fitRange 14 0 1 c1401 0 16 = true := by decide +kernel
theorem verify1401at16 : fitRange 14 0 1 c1401 16 16 = true := by decide +kernel
theorem verify1401at32 : fitRange 14 0 1 c1401 32 16 = true := by decide +kernel
theorem verify1401at48 : fitRange 14 0 1 c1401 48 16 = true := by decide +kernel
theorem verify1401at64 : fitRange 14 0 1 c1401 64 16 = true := by decide +kernel
theorem verify1401at80 : fitRange 14 0 1 c1401 80 16 = true := by decide +kernel
theorem verify1401at96 : fitRange 14 0 1 c1401 96 16 = true := by decide +kernel
theorem verify1401at112 : fitRange 14 0 1 c1401 112 16 = true := by decide +kernel
theorem verify1401at128 : fitRange 14 0 1 c1401 128 16 = true := by decide +kernel
theorem verify1401at144 : fitRange 14 0 1 c1401 144 16 = true := by decide +kernel
theorem verify1401at160 : fitRange 14 0 1 c1401 160 16 = true := by decide +kernel
theorem verify1401at176 : fitRange 14 0 1 c1401 176 16 = true := by decide +kernel
theorem verify1401at192 : fitRange 14 0 1 c1401 192 16 = true := by decide +kernel
theorem verify1401at208 : fitRange 14 0 1 c1401 208 16 = true := by decide +kernel
theorem verify1401at224 : fitRange 14 0 1 c1401 224 16 = true := by decide +kernel
theorem verify1401at240 : fitRange 14 0 1 c1401 240 16 = true := by decide +kernel
theorem verify1401at256 : fitRange 14 0 1 c1401 256 16 = true := by decide +kernel
theorem verify1401at272 : fitRange 14 0 1 c1401 272 16 = true := by decide +kernel
theorem verify1401at288 : fitRange 14 0 1 c1401 288 16 = true := by decide +kernel
theorem verify1401at304 : fitRange 14 0 1 c1401 304 16 = true := by decide +kernel
theorem verify1401at320 : fitRange 14 0 1 c1401 320 12 = true := by decide +kernel

theorem whole1401 : fitRange 14 0 1 c1401 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1401at0 verify1401at16) (fit_append (x:=16) (y:=16) verify1401at32 verify1401at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1401at64 verify1401at80) (fit_append (x:=16) (y:=16) verify1401at96 verify1401at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1401at128 verify1401at144) (fit_append (x:=16) (y:=16) verify1401at160 verify1401at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1401at192 verify1401at208) (fit_append (x:=16) (y:=16) verify1401at224 verify1401at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1401at256 verify1401at272) (fit_append (x:=16) (y:=16) verify1401at288 verify1401at304)) verify1401at320))
theorem count1401 : c1401.length = 332 := by decide +kernel

theorem fitted1401 : Fitted 14 0 1 EdenSix.c1401 := by
  have h : central 14 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 14 0 1 h) safe1401 whole1401 count1401 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1401
#print axioms EdenTri.Raw.fitted1401
