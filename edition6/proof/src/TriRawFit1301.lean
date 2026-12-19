import TriRawFitBridge
import TriRawVerified
import TriRawAt1301
import S6Raw1301

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1301at0 : fitRange 13 0 1 c1301 0 16 = true := by decide +kernel
theorem verify1301at16 : fitRange 13 0 1 c1301 16 16 = true := by decide +kernel
theorem verify1301at32 : fitRange 13 0 1 c1301 32 16 = true := by decide +kernel
theorem verify1301at48 : fitRange 13 0 1 c1301 48 16 = true := by decide +kernel
theorem verify1301at64 : fitRange 13 0 1 c1301 64 16 = true := by decide +kernel
theorem verify1301at80 : fitRange 13 0 1 c1301 80 16 = true := by decide +kernel
theorem verify1301at96 : fitRange 13 0 1 c1301 96 16 = true := by decide +kernel
theorem verify1301at112 : fitRange 13 0 1 c1301 112 16 = true := by decide +kernel
theorem verify1301at128 : fitRange 13 0 1 c1301 128 16 = true := by decide +kernel
theorem verify1301at144 : fitRange 13 0 1 c1301 144 16 = true := by decide +kernel
theorem verify1301at160 : fitRange 13 0 1 c1301 160 16 = true := by decide +kernel
theorem verify1301at176 : fitRange 13 0 1 c1301 176 16 = true := by decide +kernel
theorem verify1301at192 : fitRange 13 0 1 c1301 192 16 = true := by decide +kernel
theorem verify1301at208 : fitRange 13 0 1 c1301 208 16 = true := by decide +kernel
theorem verify1301at224 : fitRange 13 0 1 c1301 224 16 = true := by decide +kernel
theorem verify1301at240 : fitRange 13 0 1 c1301 240 16 = true := by decide +kernel
theorem verify1301at256 : fitRange 13 0 1 c1301 256 16 = true := by decide +kernel
theorem verify1301at272 : fitRange 13 0 1 c1301 272 16 = true := by decide +kernel
theorem verify1301at288 : fitRange 13 0 1 c1301 288 16 = true := by decide +kernel
theorem verify1301at304 : fitRange 13 0 1 c1301 304 16 = true := by decide +kernel
theorem verify1301at320 : fitRange 13 0 1 c1301 320 8 = true := by decide +kernel

theorem whole1301 : fitRange 13 0 1 c1301 0 328 = true :=
  (fit_append (x:=256) (y:=72) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1301at0 verify1301at16) (fit_append (x:=16) (y:=16) verify1301at32 verify1301at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1301at64 verify1301at80) (fit_append (x:=16) (y:=16) verify1301at96 verify1301at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1301at128 verify1301at144) (fit_append (x:=16) (y:=16) verify1301at160 verify1301at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1301at192 verify1301at208) (fit_append (x:=16) (y:=16) verify1301at224 verify1301at240)))) (fit_append (x:=64) (y:=8) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1301at256 verify1301at272) (fit_append (x:=16) (y:=16) verify1301at288 verify1301at304)) verify1301at320))
theorem count1301 : c1301.length = 328 := by decide +kernel

theorem fitted1301 : Fitted 13 0 1 EdenSix.c1301 := by
  have h : central 13 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 13 0 1 h) safe1301 whole1301 count1301 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1301
#print axioms EdenTri.Raw.fitted1301
