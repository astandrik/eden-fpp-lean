import TriRawFitBridge
import TriRawVerified
import TriRawAt1202
import S6Raw1202

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1202at0 : fitRange 12 0 2 c1202 0 16 = true := by decide +kernel
theorem verify1202at16 : fitRange 12 0 2 c1202 16 16 = true := by decide +kernel
theorem verify1202at32 : fitRange 12 0 2 c1202 32 16 = true := by decide +kernel
theorem verify1202at48 : fitRange 12 0 2 c1202 48 16 = true := by decide +kernel
theorem verify1202at64 : fitRange 12 0 2 c1202 64 16 = true := by decide +kernel
theorem verify1202at80 : fitRange 12 0 2 c1202 80 16 = true := by decide +kernel
theorem verify1202at96 : fitRange 12 0 2 c1202 96 16 = true := by decide +kernel
theorem verify1202at112 : fitRange 12 0 2 c1202 112 16 = true := by decide +kernel
theorem verify1202at128 : fitRange 12 0 2 c1202 128 16 = true := by decide +kernel
theorem verify1202at144 : fitRange 12 0 2 c1202 144 16 = true := by decide +kernel
theorem verify1202at160 : fitRange 12 0 2 c1202 160 16 = true := by decide +kernel
theorem verify1202at176 : fitRange 12 0 2 c1202 176 16 = true := by decide +kernel
theorem verify1202at192 : fitRange 12 0 2 c1202 192 16 = true := by decide +kernel
theorem verify1202at208 : fitRange 12 0 2 c1202 208 16 = true := by decide +kernel
theorem verify1202at224 : fitRange 12 0 2 c1202 224 16 = true := by decide +kernel
theorem verify1202at240 : fitRange 12 0 2 c1202 240 16 = true := by decide +kernel
theorem verify1202at256 : fitRange 12 0 2 c1202 256 16 = true := by decide +kernel
theorem verify1202at272 : fitRange 12 0 2 c1202 272 16 = true := by decide +kernel
theorem verify1202at288 : fitRange 12 0 2 c1202 288 16 = true := by decide +kernel
theorem verify1202at304 : fitRange 12 0 2 c1202 304 16 = true := by decide +kernel
theorem verify1202at320 : fitRange 12 0 2 c1202 320 4 = true := by decide +kernel

theorem whole1202 : fitRange 12 0 2 c1202 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1202at0 verify1202at16) (fit_append (x:=16) (y:=16) verify1202at32 verify1202at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1202at64 verify1202at80) (fit_append (x:=16) (y:=16) verify1202at96 verify1202at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1202at128 verify1202at144) (fit_append (x:=16) (y:=16) verify1202at160 verify1202at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1202at192 verify1202at208) (fit_append (x:=16) (y:=16) verify1202at224 verify1202at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1202at256 verify1202at272) (fit_append (x:=16) (y:=16) verify1202at288 verify1202at304)) verify1202at320))
theorem count1202 : c1202.length = 324 := by decide +kernel

theorem fitted1202 : Fitted 12 0 2 EdenSix.c1202 := by
  have h : central 12 0 2 := by unfold central; omega
  exact fitted_of h (exact_all 12 0 2 h) safe1202 whole1202 count1202 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1202
#print axioms EdenTri.Raw.fitted1202
