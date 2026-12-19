import TriRawFitBridge
import TriRawVerified
import TriRawAt1022
import S6Raw1022

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1022at0 : fitRange 10 2 2 c1022 0 16 = true := by decide +kernel
theorem verify1022at16 : fitRange 10 2 2 c1022 16 16 = true := by decide +kernel
theorem verify1022at32 : fitRange 10 2 2 c1022 32 16 = true := by decide +kernel
theorem verify1022at48 : fitRange 10 2 2 c1022 48 16 = true := by decide +kernel
theorem verify1022at64 : fitRange 10 2 2 c1022 64 16 = true := by decide +kernel
theorem verify1022at80 : fitRange 10 2 2 c1022 80 16 = true := by decide +kernel
theorem verify1022at96 : fitRange 10 2 2 c1022 96 16 = true := by decide +kernel
theorem verify1022at112 : fitRange 10 2 2 c1022 112 16 = true := by decide +kernel
theorem verify1022at128 : fitRange 10 2 2 c1022 128 16 = true := by decide +kernel
theorem verify1022at144 : fitRange 10 2 2 c1022 144 16 = true := by decide +kernel
theorem verify1022at160 : fitRange 10 2 2 c1022 160 16 = true := by decide +kernel
theorem verify1022at176 : fitRange 10 2 2 c1022 176 16 = true := by decide +kernel
theorem verify1022at192 : fitRange 10 2 2 c1022 192 16 = true := by decide +kernel
theorem verify1022at208 : fitRange 10 2 2 c1022 208 16 = true := by decide +kernel
theorem verify1022at224 : fitRange 10 2 2 c1022 224 16 = true := by decide +kernel
theorem verify1022at240 : fitRange 10 2 2 c1022 240 16 = true := by decide +kernel
theorem verify1022at256 : fitRange 10 2 2 c1022 256 16 = true := by decide +kernel
theorem verify1022at272 : fitRange 10 2 2 c1022 272 16 = true := by decide +kernel
theorem verify1022at288 : fitRange 10 2 2 c1022 288 16 = true := by decide +kernel
theorem verify1022at304 : fitRange 10 2 2 c1022 304 12 = true := by decide +kernel

theorem whole1022 : fitRange 10 2 2 c1022 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1022at0 verify1022at16) (fit_append (x:=16) (y:=16) verify1022at32 verify1022at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1022at64 verify1022at80) (fit_append (x:=16) (y:=16) verify1022at96 verify1022at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1022at128 verify1022at144) (fit_append (x:=16) (y:=16) verify1022at160 verify1022at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1022at192 verify1022at208) (fit_append (x:=16) (y:=16) verify1022at224 verify1022at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1022at256 verify1022at272) (fit_append (x:=16) (y:=12) verify1022at288 verify1022at304)))
theorem count1022 : c1022.length = 316 := by decide +kernel

theorem fitted1022 : Fitted 10 2 2 EdenSix.c1022 := by
  have h : central 10 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 10 2 2 h) safe1022 whole1022 count1022 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1022
#print axioms EdenTri.Raw.fitted1022
