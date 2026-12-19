import TriRawFitBridge
import TriRawVerified
import TriRawAt1522
import S6Raw1522

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify1522at0 : fitRange 15 2 2 c1522 0 16 = true := by decide +kernel
theorem verify1522at16 : fitRange 15 2 2 c1522 16 16 = true := by decide +kernel
theorem verify1522at32 : fitRange 15 2 2 c1522 32 16 = true := by decide +kernel
theorem verify1522at48 : fitRange 15 2 2 c1522 48 16 = true := by decide +kernel
theorem verify1522at64 : fitRange 15 2 2 c1522 64 16 = true := by decide +kernel
theorem verify1522at80 : fitRange 15 2 2 c1522 80 16 = true := by decide +kernel
theorem verify1522at96 : fitRange 15 2 2 c1522 96 16 = true := by decide +kernel
theorem verify1522at112 : fitRange 15 2 2 c1522 112 16 = true := by decide +kernel
theorem verify1522at128 : fitRange 15 2 2 c1522 128 16 = true := by decide +kernel
theorem verify1522at144 : fitRange 15 2 2 c1522 144 16 = true := by decide +kernel
theorem verify1522at160 : fitRange 15 2 2 c1522 160 16 = true := by decide +kernel
theorem verify1522at176 : fitRange 15 2 2 c1522 176 16 = true := by decide +kernel
theorem verify1522at192 : fitRange 15 2 2 c1522 192 16 = true := by decide +kernel
theorem verify1522at208 : fitRange 15 2 2 c1522 208 16 = true := by decide +kernel
theorem verify1522at224 : fitRange 15 2 2 c1522 224 16 = true := by decide +kernel
theorem verify1522at240 : fitRange 15 2 2 c1522 240 16 = true := by decide +kernel
theorem verify1522at256 : fitRange 15 2 2 c1522 256 16 = true := by decide +kernel
theorem verify1522at272 : fitRange 15 2 2 c1522 272 16 = true := by decide +kernel
theorem verify1522at288 : fitRange 15 2 2 c1522 288 16 = true := by decide +kernel
theorem verify1522at304 : fitRange 15 2 2 c1522 304 16 = true := by decide +kernel
theorem verify1522at320 : fitRange 15 2 2 c1522 320 16 = true := by decide +kernel

theorem whole1522 : fitRange 15 2 2 c1522 0 336 = true :=
  (fit_append (x:=256) (y:=80) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1522at0 verify1522at16) (fit_append (x:=16) (y:=16) verify1522at32 verify1522at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1522at64 verify1522at80) (fit_append (x:=16) (y:=16) verify1522at96 verify1522at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1522at128 verify1522at144) (fit_append (x:=16) (y:=16) verify1522at160 verify1522at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1522at192 verify1522at208) (fit_append (x:=16) (y:=16) verify1522at224 verify1522at240)))) (fit_append (x:=64) (y:=16) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify1522at256 verify1522at272) (fit_append (x:=16) (y:=16) verify1522at288 verify1522at304)) verify1522at320))
theorem count1522 : c1522.length = 336 := by decide +kernel

theorem fitted1522 : Fitted 15 2 2 EdenSix.c1522 := by
  have h : central 15 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 15 2 2 h) safe1522 whole1522 count1522 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted1522
#print axioms EdenTri.Raw.fitted1522
