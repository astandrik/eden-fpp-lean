import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0110

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0110at0 : fitRange 1 1 0 c0110 0 10 = true := by decide +kernel
theorem actual0110at10 : fitRange 1 1 0 c0110 10 10 = true := by decide +kernel
theorem actual0110at20 : fitRange 1 1 0 c0110 20 10 = true := by decide +kernel
theorem actual0110at30 : fitRange 1 1 0 c0110 30 10 = true := by decide +kernel
theorem actual0110at40 : fitRange 1 1 0 c0110 40 10 = true := by decide +kernel
theorem actual0110at50 : fitRange 1 1 0 c0110 50 10 = true := by decide +kernel
theorem actual0110at60 : fitRange 1 1 0 c0110 60 10 = true := by decide +kernel
theorem actual0110at70 : fitRange 1 1 0 c0110 70 10 = true := by decide +kernel
theorem actual0110at80 : fitRange 1 1 0 c0110 80 10 = true := by decide +kernel
theorem actual0110at90 : fitRange 1 1 0 c0110 90 10 = true := by decide +kernel
theorem actual0110at100 : fitRange 1 1 0 c0110 100 10 = true := by decide +kernel
theorem actual0110at110 : fitRange 1 1 0 c0110 110 10 = true := by decide +kernel
theorem actual0110at120 : fitRange 1 1 0 c0110 120 10 = true := by decide +kernel
theorem actual0110at130 : fitRange 1 1 0 c0110 130 10 = true := by decide +kernel
theorem actual0110at140 : fitRange 1 1 0 c0110 140 10 = true := by decide +kernel
theorem actual0110at150 : fitRange 1 1 0 c0110 150 10 = true := by decide +kernel
theorem actual0110at160 : fitRange 1 1 0 c0110 160 10 = true := by decide +kernel
theorem actual0110at170 : fitRange 1 1 0 c0110 170 10 = true := by decide +kernel
theorem actual0110at180 : fitRange 1 1 0 c0110 180 10 = true := by decide +kernel
theorem actual0110at190 : fitRange 1 1 0 c0110 190 10 = true := by decide +kernel
theorem actual0110at200 : fitRange 1 1 0 c0110 200 10 = true := by decide +kernel
theorem actual0110at210 : fitRange 1 1 0 c0110 210 10 = true := by decide +kernel
theorem actual0110at220 : fitRange 1 1 0 c0110 220 10 = true := by decide +kernel
theorem actual0110at230 : fitRange 1 1 0 c0110 230 10 = true := by decide +kernel
theorem actual0110at240 : fitRange 1 1 0 c0110 240 10 = true := by decide +kernel
theorem actual0110at250 : fitRange 1 1 0 c0110 250 10 = true := by decide +kernel
theorem actual0110at260 : fitRange 1 1 0 c0110 260 10 = true := by decide +kernel
theorem actual0110at270 : fitRange 1 1 0 c0110 270 10 = true := by decide +kernel

theorem fitted0110 : Fitted 1 1 0 c0110 := by
  have h : central 1 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0110at0 (fit_append (x:=10) (y:=10) actual0110at10 actual0110at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0110at30 actual0110at40) (fit_append (x:=10) (y:=10) actual0110at50 actual0110at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0110at70 (fit_append (x:=10) (y:=10) actual0110at80 actual0110at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0110at100 actual0110at110) (fit_append (x:=10) (y:=10) actual0110at120 actual0110at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0110at140 (fit_append (x:=10) (y:=10) actual0110at150 actual0110at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0110at170 actual0110at180) (fit_append (x:=10) (y:=10) actual0110at190 actual0110at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0110at210 (fit_append (x:=10) (y:=10) actual0110at220 actual0110at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0110at240 actual0110at250) (fit_append (x:=10) (y:=10) actual0110at260 actual0110at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0110
