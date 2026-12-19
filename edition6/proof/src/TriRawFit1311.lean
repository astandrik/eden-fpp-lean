import TriRawFitBridge
import TriRawVerified
import TriRawAt1311
import S6Raw1311

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1311at0 : fitRange 13 1 1 c1311 0 16 = true := by decide +kernel
theorem verify1311at16 : fitRange 13 1 1 c1311 16 16 = true := by decide +kernel
theorem verify1311at32 : fitRange 13 1 1 c1311 32 16 = true := by decide +kernel
theorem verify1311at48 : fitRange 13 1 1 c1311 48 16 = true := by decide +kernel
theorem verify1311at64 : fitRange 13 1 1 c1311 64 16 = true := by decide +kernel
theorem verify1311at80 : fitRange 13 1 1 c1311 80 16 = true := by decide +kernel
theorem verify1311at96 : fitRange 13 1 1 c1311 96 16 = true := by decide +kernel
theorem verify1311at112 : fitRange 13 1 1 c1311 112 16 = true := by decide +kernel
theorem verify1311at128 : fitRange 13 1 1 c1311 128 16 = true := by decide +kernel
theorem verify1311at144 : fitRange 13 1 1 c1311 144 16 = true := by decide +kernel
theorem verify1311at160 : fitRange 13 1 1 c1311 160 16 = true := by decide +kernel
theorem verify1311at176 : fitRange 13 1 1 c1311 176 16 = true := by decide +kernel
theorem verify1311at192 : fitRange 13 1 1 c1311 192 16 = true := by decide +kernel
theorem verify1311at208 : fitRange 13 1 1 c1311 208 16 = true := by decide +kernel
theorem verify1311at224 : fitRange 13 1 1 c1311 224 16 = true := by decide +kernel
theorem verify1311at240 : fitRange 13 1 1 c1311 240 16 = true := by decide +kernel
theorem verify1311at256 : fitRange 13 1 1 c1311 256 16 = true := by decide +kernel
theorem verify1311at272 : fitRange 13 1 1 c1311 272 16 = true := by decide +kernel
theorem verify1311at288 : fitRange 13 1 1 c1311 288 16 = true := by decide +kernel
theorem verify1311at304 : fitRange 13 1 1 c1311 304 16 = true := by decide +kernel
theorem verify1311at320 : fitRange 13 1 1 c1311 320 8 = true := by decide +kernel

theorem whole1311 : fitRange 13 1 1 c1311 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1311at0 verify1311at16) (fit_append (x:=16) (y:=16) verify1311at32 verify1311at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1311at64 verify1311at80) (fit_append (x:=16) (y:=16) verify1311at96 verify1311at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1311at128 verify1311at144) (fit_append (x:=16) (y:=16) verify1311at160 verify1311at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1311at192 verify1311at208) (fit_append (x:=16) (y:=16) verify1311at224 verify1311at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1311at256 verify1311at272) (fit_append (x:=16) (y:=16) verify1311at288 verify1311at304)) verify1311at320))
theorem count1311 : c1311.length = 328 := by decide +kernel

theorem fitted1311 : Fitted 13 1 1 EdenSix.c1311 := by
  have h : central 13 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 13 1 1 h) safe1311 whole1311 count1311 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1311
#print axioms EdenTri.Raw.fitted1311
