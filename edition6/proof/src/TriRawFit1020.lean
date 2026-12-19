import TriRawFitBridge
import TriRawVerified
import TriRawAt1020
import S6Raw1020

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1020at0 : fitRange 10 2 0 c1020 0 16 = true := by decide +kernel
theorem verify1020at16 : fitRange 10 2 0 c1020 16 16 = true := by decide +kernel
theorem verify1020at32 : fitRange 10 2 0 c1020 32 16 = true := by decide +kernel
theorem verify1020at48 : fitRange 10 2 0 c1020 48 16 = true := by decide +kernel
theorem verify1020at64 : fitRange 10 2 0 c1020 64 16 = true := by decide +kernel
theorem verify1020at80 : fitRange 10 2 0 c1020 80 16 = true := by decide +kernel
theorem verify1020at96 : fitRange 10 2 0 c1020 96 16 = true := by decide +kernel
theorem verify1020at112 : fitRange 10 2 0 c1020 112 16 = true := by decide +kernel
theorem verify1020at128 : fitRange 10 2 0 c1020 128 16 = true := by decide +kernel
theorem verify1020at144 : fitRange 10 2 0 c1020 144 16 = true := by decide +kernel
theorem verify1020at160 : fitRange 10 2 0 c1020 160 16 = true := by decide +kernel
theorem verify1020at176 : fitRange 10 2 0 c1020 176 16 = true := by decide +kernel
theorem verify1020at192 : fitRange 10 2 0 c1020 192 16 = true := by decide +kernel
theorem verify1020at208 : fitRange 10 2 0 c1020 208 16 = true := by decide +kernel
theorem verify1020at224 : fitRange 10 2 0 c1020 224 16 = true := by decide +kernel
theorem verify1020at240 : fitRange 10 2 0 c1020 240 16 = true := by decide +kernel
theorem verify1020at256 : fitRange 10 2 0 c1020 256 16 = true := by decide +kernel
theorem verify1020at272 : fitRange 10 2 0 c1020 272 16 = true := by decide +kernel
theorem verify1020at288 : fitRange 10 2 0 c1020 288 16 = true := by decide +kernel
theorem verify1020at304 : fitRange 10 2 0 c1020 304 12 = true := by decide +kernel

theorem whole1020 : fitRange 10 2 0 c1020 0 316 = true :=
  (fit_append (x:=256) (y:=60) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1020at0 verify1020at16) (fit_append (x:=16) (y:=16) verify1020at32 verify1020at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1020at64 verify1020at80) (fit_append (x:=16) (y:=16) verify1020at96 verify1020at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1020at128 verify1020at144) (fit_append (x:=16) (y:=16) verify1020at160 verify1020at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1020at192 verify1020at208) (fit_append (x:=16) (y:=16) verify1020at224 verify1020at240)))) (fit_append (x:=32) (y:=28) (fit_append (x:=16) (y:=16) verify1020at256 verify1020at272) (fit_append (x:=16) (y:=12) verify1020at288 verify1020at304)))
theorem count1020 : c1020.length = 316 := by decide +kernel

theorem fitted1020 : Fitted 10 2 0 EdenSix.c1020 := by
  have h : central 10 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 10 2 0 h) safe1020 whole1020 count1020 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1020
#print axioms EdenTri.Raw.fitted1020
