import TriRawFitBridge
import TriRawVerified
import TriRawAt0822
import S6Raw0822

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0822at0 : fitRange 8 2 2 c0822 0 16 = true := by decide +kernel
theorem verify0822at16 : fitRange 8 2 2 c0822 16 16 = true := by decide +kernel
theorem verify0822at32 : fitRange 8 2 2 c0822 32 16 = true := by decide +kernel
theorem verify0822at48 : fitRange 8 2 2 c0822 48 16 = true := by decide +kernel
theorem verify0822at64 : fitRange 8 2 2 c0822 64 16 = true := by decide +kernel
theorem verify0822at80 : fitRange 8 2 2 c0822 80 16 = true := by decide +kernel
theorem verify0822at96 : fitRange 8 2 2 c0822 96 16 = true := by decide +kernel
theorem verify0822at112 : fitRange 8 2 2 c0822 112 16 = true := by decide +kernel
theorem verify0822at128 : fitRange 8 2 2 c0822 128 16 = true := by decide +kernel
theorem verify0822at144 : fitRange 8 2 2 c0822 144 16 = true := by decide +kernel
theorem verify0822at160 : fitRange 8 2 2 c0822 160 16 = true := by decide +kernel
theorem verify0822at176 : fitRange 8 2 2 c0822 176 16 = true := by decide +kernel
theorem verify0822at192 : fitRange 8 2 2 c0822 192 16 = true := by decide +kernel
theorem verify0822at208 : fitRange 8 2 2 c0822 208 16 = true := by decide +kernel
theorem verify0822at224 : fitRange 8 2 2 c0822 224 16 = true := by decide +kernel
theorem verify0822at240 : fitRange 8 2 2 c0822 240 16 = true := by decide +kernel
theorem verify0822at256 : fitRange 8 2 2 c0822 256 16 = true := by decide +kernel
theorem verify0822at272 : fitRange 8 2 2 c0822 272 16 = true := by decide +kernel
theorem verify0822at288 : fitRange 8 2 2 c0822 288 16 = true := by decide +kernel
theorem verify0822at304 : fitRange 8 2 2 c0822 304 4 = true := by decide +kernel

theorem whole0822 : fitRange 8 2 2 c0822 0 308 = true :=
  (fit_append (x:=256) (y:=52) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0822at0 verify0822at16) (fit_append (x:=16) (y:=16) verify0822at32 verify0822at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0822at64 verify0822at80) (fit_append (x:=16) (y:=16) verify0822at96 verify0822at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0822at128 verify0822at144) (fit_append (x:=16) (y:=16) verify0822at160 verify0822at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0822at192 verify0822at208) (fit_append (x:=16) (y:=16) verify0822at224 verify0822at240)))) (fit_append (x:=32) (y:=20) (fit_append (x:=16) (y:=16) verify0822at256 verify0822at272) (fit_append (x:=16) (y:=4) verify0822at288 verify0822at304)))
theorem count0822 : c0822.length = 308 := by decide +kernel

theorem fitted0822 : Fitted 8 2 2 EdenSix.c0822 := by
  have h : central 8 2 2 := by unfold central; omega
  exact fitted_of h (exact_all 8 2 2 h) safe0822 whole0822 count0822 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0822
#print axioms EdenTri.Raw.fitted0822
