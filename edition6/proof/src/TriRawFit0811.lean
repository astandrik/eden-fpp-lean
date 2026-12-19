import TriRawFitBridge
import TriRawVerified
import TriRawAt0811
import S6Raw0811

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0811at0 : fitRange 8 1 1 c0811 0 16 = true := by decide +kernel
theorem verify0811at16 : fitRange 8 1 1 c0811 16 16 = true := by decide +kernel
theorem verify0811at32 : fitRange 8 1 1 c0811 32 16 = true := by decide +kernel
theorem verify0811at48 : fitRange 8 1 1 c0811 48 16 = true := by decide +kernel
theorem verify0811at64 : fitRange 8 1 1 c0811 64 16 = true := by decide +kernel
theorem verify0811at80 : fitRange 8 1 1 c0811 80 16 = true := by decide +kernel
theorem verify0811at96 : fitRange 8 1 1 c0811 96 16 = true := by decide +kernel
theorem verify0811at112 : fitRange 8 1 1 c0811 112 16 = true := by decide +kernel
theorem verify0811at128 : fitRange 8 1 1 c0811 128 16 = true := by decide +kernel
theorem verify0811at144 : fitRange 8 1 1 c0811 144 16 = true := by decide +kernel
theorem verify0811at160 : fitRange 8 1 1 c0811 160 16 = true := by decide +kernel
theorem verify0811at176 : fitRange 8 1 1 c0811 176 16 = true := by decide +kernel
theorem verify0811at192 : fitRange 8 1 1 c0811 192 16 = true := by decide +kernel
theorem verify0811at208 : fitRange 8 1 1 c0811 208 16 = true := by decide +kernel
theorem verify0811at224 : fitRange 8 1 1 c0811 224 16 = true := by decide +kernel
theorem verify0811at240 : fitRange 8 1 1 c0811 240 16 = true := by decide +kernel
theorem verify0811at256 : fitRange 8 1 1 c0811 256 16 = true := by decide +kernel
theorem verify0811at272 : fitRange 8 1 1 c0811 272 16 = true := by decide +kernel
theorem verify0811at288 : fitRange 8 1 1 c0811 288 16 = true := by decide +kernel
theorem verify0811at304 : fitRange 8 1 1 c0811 304 4 = true := by decide +kernel

theorem whole0811 : fitRange 8 1 1 c0811 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0811at0 verify0811at16) (fit_append (x:=16) (y:=16) verify0811at32 verify0811at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0811at64 verify0811at80) (fit_append (x:=16) (y:=16) verify0811at96 verify0811at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0811at128 verify0811at144) (fit_append (x:=16) (y:=16) verify0811at160 verify0811at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0811at192 verify0811at208) (fit_append (x:=16) (y:=16) verify0811at224 verify0811at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0811at256 verify0811at272) (fit_append (x:=16) (y:=4) verify0811at288 verify0811at304)))
theorem count0811 : c0811.length = 308 := by decide +kernel

theorem fitted0811 : Fitted 8 1 1 EdenSix.c0811 := by
  have h : central 8 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 8 1 1 h) safe0811 whole0811 count0811 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0811
#print axioms EdenTri.Raw.fitted0811
