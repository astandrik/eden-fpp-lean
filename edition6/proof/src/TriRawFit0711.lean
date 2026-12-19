import TriRawFitBridge
import TriRawVerified
import TriRawAt0711
import S6Raw0711

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0711at0 : fitRange 7 1 1 c0711 0 16 = true := by decide +kernel
theorem verify0711at16 : fitRange 7 1 1 c0711 16 16 = true := by decide +kernel
theorem verify0711at32 : fitRange 7 1 1 c0711 32 16 = true := by decide +kernel
theorem verify0711at48 : fitRange 7 1 1 c0711 48 16 = true := by decide +kernel
theorem verify0711at64 : fitRange 7 1 1 c0711 64 16 = true := by decide +kernel
theorem verify0711at80 : fitRange 7 1 1 c0711 80 16 = true := by decide +kernel
theorem verify0711at96 : fitRange 7 1 1 c0711 96 16 = true := by decide +kernel
theorem verify0711at112 : fitRange 7 1 1 c0711 112 16 = true := by decide +kernel
theorem verify0711at128 : fitRange 7 1 1 c0711 128 16 = true := by decide +kernel
theorem verify0711at144 : fitRange 7 1 1 c0711 144 16 = true := by decide +kernel
theorem verify0711at160 : fitRange 7 1 1 c0711 160 16 = true := by decide +kernel
theorem verify0711at176 : fitRange 7 1 1 c0711 176 16 = true := by decide +kernel
theorem verify0711at192 : fitRange 7 1 1 c0711 192 16 = true := by decide +kernel
theorem verify0711at208 : fitRange 7 1 1 c0711 208 16 = true := by decide +kernel
theorem verify0711at224 : fitRange 7 1 1 c0711 224 16 = true := by decide +kernel
theorem verify0711at240 : fitRange 7 1 1 c0711 240 16 = true := by decide +kernel
theorem verify0711at256 : fitRange 7 1 1 c0711 256 16 = true := by decide +kernel
theorem verify0711at272 : fitRange 7 1 1 c0711 272 16 = true := by decide +kernel
theorem verify0711at288 : fitRange 7 1 1 c0711 288 16 = true := by decide +kernel

theorem whole0711 : fitRange 7 1 1 c0711 0 304 = true :=
  (fit_append (x:=256) (y:=48) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0711at0 verify0711at16) (fit_append (x:=16) (y:=16) verify0711at32 verify0711at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0711at64 verify0711at80) (fit_append (x:=16) (y:=16) verify0711at96 verify0711at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0711at128 verify0711at144) (fit_append (x:=16) (y:=16) verify0711at160 verify0711at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0711at192 verify0711at208) (fit_append (x:=16) (y:=16) verify0711at224 verify0711at240)))) (fit_append (x:=32) (y:=16) (fit_append (x:=16) (y:=16) verify0711at256 verify0711at272) verify0711at288))
theorem count0711 : c0711.length = 304 := by decide +kernel

theorem fitted0711 : Fitted 7 1 1 EdenSix.c0711 := by
  have h : central 7 1 1 := by unfold central; omega
  exact fitted_of h (exact_all 7 1 1 h) safe0711 whole0711 count0711 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0711
#print axioms EdenTri.Raw.fitted0711
