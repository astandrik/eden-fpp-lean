import TriRawFitBridge
import TriRawVerified
import TriRawAt1601
import S6Raw1601

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1601at0 : fitRange 16 0 1 c1601 0 16 = true := by decide +kernel
theorem verify1601at16 : fitRange 16 0 1 c1601 16 16 = true := by decide +kernel
theorem verify1601at32 : fitRange 16 0 1 c1601 32 16 = true := by decide +kernel
theorem verify1601at48 : fitRange 16 0 1 c1601 48 16 = true := by decide +kernel
theorem verify1601at64 : fitRange 16 0 1 c1601 64 16 = true := by decide +kernel
theorem verify1601at80 : fitRange 16 0 1 c1601 80 16 = true := by decide +kernel
theorem verify1601at96 : fitRange 16 0 1 c1601 96 16 = true := by decide +kernel
theorem verify1601at112 : fitRange 16 0 1 c1601 112 16 = true := by decide +kernel
theorem verify1601at128 : fitRange 16 0 1 c1601 128 16 = true := by decide +kernel
theorem verify1601at144 : fitRange 16 0 1 c1601 144 16 = true := by decide +kernel
theorem verify1601at160 : fitRange 16 0 1 c1601 160 16 = true := by decide +kernel
theorem verify1601at176 : fitRange 16 0 1 c1601 176 16 = true := by decide +kernel
theorem verify1601at192 : fitRange 16 0 1 c1601 192 16 = true := by decide +kernel
theorem verify1601at208 : fitRange 16 0 1 c1601 208 16 = true := by decide +kernel
theorem verify1601at224 : fitRange 16 0 1 c1601 224 16 = true := by decide +kernel
theorem verify1601at240 : fitRange 16 0 1 c1601 240 16 = true := by decide +kernel
theorem verify1601at256 : fitRange 16 0 1 c1601 256 16 = true := by decide +kernel
theorem verify1601at272 : fitRange 16 0 1 c1601 272 16 = true := by decide +kernel
theorem verify1601at288 : fitRange 16 0 1 c1601 288 16 = true := by decide +kernel
theorem verify1601at304 : fitRange 16 0 1 c1601 304 16 = true := by decide +kernel
theorem verify1601at320 : fitRange 16 0 1 c1601 320 16 = true := by decide +kernel
theorem verify1601at336 : fitRange 16 0 1 c1601 336 4 = true := by decide +kernel

theorem whole1601 : fitRange 16 0 1 c1601 0 340 = true :=
  (fit_append (x:=256) (y:=84) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1601at0 verify1601at16) (fit_append (x:=16) (y:=16) verify1601at32 verify1601at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1601at64 verify1601at80) (fit_append (x:=16) (y:=16) verify1601at96 verify1601at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1601at128 verify1601at144) (fit_append (x:=16) (y:=16) verify1601at160 verify1601at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1601at192 verify1601at208) (fit_append (x:=16) (y:=16) verify1601at224 verify1601at240)))) (fit_append (x:=64) (y:=20) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1601at256 verify1601at272) (fit_append (x:=16) (y:=16) verify1601at288 verify1601at304)) (fit_append (x:=16) (y:=4) verify1601at320 verify1601at336)))
theorem count1601 : c1601.length = 340 := by decide +kernel

theorem fitted1601 : Fitted 16 0 1 EdenSix.c1601 := by
  have h : central 16 0 1 := by unfold central; omega
  exact fitted_of h (exact_all 16 0 1 h) safe1601 whole1601 count1601 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1601
#print axioms EdenTri.Raw.fitted1601
