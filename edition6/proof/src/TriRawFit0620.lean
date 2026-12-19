import TriRawFitBridge
import TriRawVerified
import TriRawAt0620
import S6Raw0620

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0620at0 : fitRange 6 2 0 c0620 0 16 = true := by decide +kernel
theorem verify0620at16 : fitRange 6 2 0 c0620 16 16 = true := by decide +kernel
theorem verify0620at32 : fitRange 6 2 0 c0620 32 16 = true := by decide +kernel
theorem verify0620at48 : fitRange 6 2 0 c0620 48 16 = true := by decide +kernel
theorem verify0620at64 : fitRange 6 2 0 c0620 64 16 = true := by decide +kernel
theorem verify0620at80 : fitRange 6 2 0 c0620 80 16 = true := by decide +kernel
theorem verify0620at96 : fitRange 6 2 0 c0620 96 16 = true := by decide +kernel
theorem verify0620at112 : fitRange 6 2 0 c0620 112 16 = true := by decide +kernel
theorem verify0620at128 : fitRange 6 2 0 c0620 128 16 = true := by decide +kernel
theorem verify0620at144 : fitRange 6 2 0 c0620 144 16 = true := by decide +kernel
theorem verify0620at160 : fitRange 6 2 0 c0620 160 16 = true := by decide +kernel
theorem verify0620at176 : fitRange 6 2 0 c0620 176 16 = true := by decide +kernel
theorem verify0620at192 : fitRange 6 2 0 c0620 192 16 = true := by decide +kernel
theorem verify0620at208 : fitRange 6 2 0 c0620 208 16 = true := by decide +kernel
theorem verify0620at224 : fitRange 6 2 0 c0620 224 16 = true := by decide +kernel
theorem verify0620at240 : fitRange 6 2 0 c0620 240 16 = true := by decide +kernel
theorem verify0620at256 : fitRange 6 2 0 c0620 256 16 = true := by decide +kernel
theorem verify0620at272 : fitRange 6 2 0 c0620 272 16 = true := by decide +kernel
theorem verify0620at288 : fitRange 6 2 0 c0620 288 12 = true := by decide +kernel

theorem whole0620 : fitRange 6 2 0 c0620 0 300 = true :=
  (fit_append (x:=256) (y:=44) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0620at0 verify0620at16) (fit_append (x:=16) (y:=16) verify0620at32 verify0620at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0620at64 verify0620at80) (fit_append (x:=16) (y:=16) verify0620at96 verify0620at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0620at128 verify0620at144) (fit_append (x:=16) (y:=16) verify0620at160 verify0620at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0620at192 verify0620at208) (fit_append (x:=16) (y:=16) verify0620at224 verify0620at240)))) (fit_append (x:=32) (y:=12) (fit_append (x:=16) (y:=16) verify0620at256 verify0620at272) verify0620at288))
theorem count0620 : c0620.length = 300 := by decide +kernel

theorem fitted0620 : Fitted 6 2 0 EdenSix.c0620 := by
  have h : central 6 2 0 := by unfold central; omega
  exact fitted_of h (exact_all 6 2 0 h) safe0620 whole0620 count0620 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0620
#print axioms EdenTri.Raw.fitted0620
