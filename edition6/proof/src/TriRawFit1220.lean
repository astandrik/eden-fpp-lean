import TriRawFitBridge
import TriRawVerified
import TriRawAt1220
import S6Raw1220

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1220at0 : fitRange 12 2 0 c1220 0 16 = true := by decide +kernel
theorem verify1220at16 : fitRange 12 2 0 c1220 16 16 = true := by decide +kernel
theorem verify1220at32 : fitRange 12 2 0 c1220 32 16 = true := by decide +kernel
theorem verify1220at48 : fitRange 12 2 0 c1220 48 16 = true := by decide +kernel
theorem verify1220at64 : fitRange 12 2 0 c1220 64 16 = true := by decide +kernel
theorem verify1220at80 : fitRange 12 2 0 c1220 80 16 = true := by decide +kernel
theorem verify1220at96 : fitRange 12 2 0 c1220 96 16 = true := by decide +kernel
theorem verify1220at112 : fitRange 12 2 0 c1220 112 16 = true := by decide +kernel
theorem verify1220at128 : fitRange 12 2 0 c1220 128 16 = true := by decide +kernel
theorem verify1220at144 : fitRange 12 2 0 c1220 144 16 = true := by decide +kernel
theorem verify1220at160 : fitRange 12 2 0 c1220 160 16 = true := by decide +kernel
theorem verify1220at176 : fitRange 12 2 0 c1220 176 16 = true := by decide +kernel
theorem verify1220at192 : fitRange 12 2 0 c1220 192 16 = true := by decide +kernel
theorem verify1220at208 : fitRange 12 2 0 c1220 208 16 = true := by decide +kernel
theorem verify1220at224 : fitRange 12 2 0 c1220 224 16 = true := by decide +kernel
theorem verify1220at240 : fitRange 12 2 0 c1220 240 16 = true := by decide +kernel
theorem verify1220at256 : fitRange 12 2 0 c1220 256 16 = true := by decide +kernel
theorem verify1220at272 : fitRange 12 2 0 c1220 272 16 = true := by decide +kernel
theorem verify1220at288 : fitRange 12 2 0 c1220 288 16 = true := by decide +kernel
theorem verify1220at304 : fitRange 12 2 0 c1220 304 16 = true := by decide +kernel
theorem verify1220at320 : fitRange 12 2 0 c1220 320 4 = true := by decide +kernel

theorem whole1220 : fitRange 12 2 0 c1220 0 324 = true :=
  (fit_append (x:=256) (y:=68) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1220at0 verify1220at16) (fit_append (x:=16) (y:=16) verify1220at32 verify1220at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1220at64 verify1220at80) (fit_append (x:=16) (y:=16) verify1220at96 verify1220at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1220at128 verify1220at144) (fit_append (x:=16) (y:=16) verify1220at160 verify1220at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1220at192 verify1220at208) (fit_append (x:=16) (y:=16) verify1220at224 verify1220at240)))) (fit_append (x:=64) (y:=4) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1220at256 verify1220at272) (fit_append (x:=16) (y:=16) verify1220at288 verify1220at304)) verify1220at320))
theorem count1220 : c1220.length = 324 := by decide +kernel

theorem fitted1220 : Fitted 12 2 0 EdenSix.c1220 := by
  have h : central 12 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 12 2 0 h) safe1220 whole1220 count1220 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1220
#print axioms EdenTri.Raw.fitted1220
