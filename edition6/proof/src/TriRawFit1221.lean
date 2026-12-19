import TriRawFitBridge
import TriRawVerified
import TriRawAt1221
import S6Raw1221

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1221at0 : fitRange 12 2 1 c1221 0 16 = true := by decide +kernel
theorem verify1221at16 : fitRange 12 2 1 c1221 16 16 = true := by decide +kernel
theorem verify1221at32 : fitRange 12 2 1 c1221 32 16 = true := by decide +kernel
theorem verify1221at48 : fitRange 12 2 1 c1221 48 16 = true := by decide +kernel
theorem verify1221at64 : fitRange 12 2 1 c1221 64 16 = true := by decide +kernel
theorem verify1221at80 : fitRange 12 2 1 c1221 80 16 = true := by decide +kernel
theorem verify1221at96 : fitRange 12 2 1 c1221 96 16 = true := by decide +kernel
theorem verify1221at112 : fitRange 12 2 1 c1221 112 16 = true := by decide +kernel
theorem verify1221at128 : fitRange 12 2 1 c1221 128 16 = true := by decide +kernel
theorem verify1221at144 : fitRange 12 2 1 c1221 144 16 = true := by decide +kernel
theorem verify1221at160 : fitRange 12 2 1 c1221 160 16 = true := by decide +kernel
theorem verify1221at176 : fitRange 12 2 1 c1221 176 16 = true := by decide +kernel
theorem verify1221at192 : fitRange 12 2 1 c1221 192 16 = true := by decide +kernel
theorem verify1221at208 : fitRange 12 2 1 c1221 208 16 = true := by decide +kernel
theorem verify1221at224 : fitRange 12 2 1 c1221 224 16 = true := by decide +kernel
theorem verify1221at240 : fitRange 12 2 1 c1221 240 16 = true := by decide +kernel
theorem verify1221at256 : fitRange 12 2 1 c1221 256 16 = true := by decide +kernel
theorem verify1221at272 : fitRange 12 2 1 c1221 272 16 = true := by decide +kernel
theorem verify1221at288 : fitRange 12 2 1 c1221 288 16 = true := by decide +kernel
theorem verify1221at304 : fitRange 12 2 1 c1221 304 16 = true := by decide +kernel
theorem verify1221at320 : fitRange 12 2 1 c1221 320 4 = true := by decide +kernel

theorem whole1221 : fitRange 12 2 1 c1221 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1221at0 verify1221at16) (fit_append (x:=16) (y:=16) verify1221at32 verify1221at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1221at64 verify1221at80) (fit_append (x:=16) (y:=16) verify1221at96 verify1221at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1221at128 verify1221at144) (fit_append (x:=16) (y:=16) verify1221at160 verify1221at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1221at192 verify1221at208) (fit_append (x:=16) (y:=16) verify1221at224 verify1221at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1221at256 verify1221at272) (fit_append (x:=16) (y:=16) verify1221at288 verify1221at304)) verify1221at320))
theorem count1221 : c1221.length = 324 := by decide +kernel

theorem fitted1221 : Fitted 12 2 1 EdenSix.c1221 := by
  have h : central 12 2 1 := by unfold central; omega
  exact fitted_of h (exact_all 12 2 1 h) safe1221 whole1221 count1221 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1221
#print axioms EdenTri.Raw.fitted1221
