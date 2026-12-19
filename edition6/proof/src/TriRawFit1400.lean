import TriRawFitBridge
import TriRawVerified
import TriRawAt1400
import S6Raw1400

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1400at0 : fitRange 14 0 0 c1400 0 16 = true := by decide +kernel
theorem verify1400at16 : fitRange 14 0 0 c1400 16 16 = true := by decide +kernel
theorem verify1400at32 : fitRange 14 0 0 c1400 32 16 = true := by decide +kernel
theorem verify1400at48 : fitRange 14 0 0 c1400 48 16 = true := by decide +kernel
theorem verify1400at64 : fitRange 14 0 0 c1400 64 16 = true := by decide +kernel
theorem verify1400at80 : fitRange 14 0 0 c1400 80 16 = true := by decide +kernel
theorem verify1400at96 : fitRange 14 0 0 c1400 96 16 = true := by decide +kernel
theorem verify1400at112 : fitRange 14 0 0 c1400 112 16 = true := by decide +kernel
theorem verify1400at128 : fitRange 14 0 0 c1400 128 16 = true := by decide +kernel
theorem verify1400at144 : fitRange 14 0 0 c1400 144 16 = true := by decide +kernel
theorem verify1400at160 : fitRange 14 0 0 c1400 160 16 = true := by decide +kernel
theorem verify1400at176 : fitRange 14 0 0 c1400 176 16 = true := by decide +kernel
theorem verify1400at192 : fitRange 14 0 0 c1400 192 16 = true := by decide +kernel
theorem verify1400at208 : fitRange 14 0 0 c1400 208 16 = true := by decide +kernel
theorem verify1400at224 : fitRange 14 0 0 c1400 224 16 = true := by decide +kernel
theorem verify1400at240 : fitRange 14 0 0 c1400 240 16 = true := by decide +kernel
theorem verify1400at256 : fitRange 14 0 0 c1400 256 16 = true := by decide +kernel
theorem verify1400at272 : fitRange 14 0 0 c1400 272 16 = true := by decide +kernel
theorem verify1400at288 : fitRange 14 0 0 c1400 288 16 = true := by decide +kernel
theorem verify1400at304 : fitRange 14 0 0 c1400 304 16 = true := by decide +kernel
theorem verify1400at320 : fitRange 14 0 0 c1400 320 12 = true := by decide +kernel

theorem whole1400 : fitRange 14 0 0 c1400 0 332 = true :=
  (fit_append (x:=256) (y:=76) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1400at0 verify1400at16) (fit_append (x:=16) (y:=16) verify1400at32 verify1400at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1400at64 verify1400at80) (fit_append (x:=16) (y:=16) verify1400at96 verify1400at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1400at128 verify1400at144) (fit_append (x:=16) (y:=16) verify1400at160 verify1400at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1400at192 verify1400at208) (fit_append (x:=16) (y:=16) verify1400at224 verify1400at240)))) (fit_append (x:=64) (y:=12) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1400at256 verify1400at272) (fit_append (x:=16) (y:=16) verify1400at288 verify1400at304)) verify1400at320))
theorem count1400 : c1400.length = 332 := by decide +kernel

theorem fitted1400 : Fitted 14 0 0 EdenSix.c1400 := by
  have h : central 14 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 14 0 0 h) safe1400 whole1400 count1400 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1400
#print axioms EdenTri.Raw.fitted1400
