import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0033

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0033at0 : fitRange 0 3 3 c0033 0 10 = true := by decide +kernel
theorem actual0033at10 : fitRange 0 3 3 c0033 10 10 = true := by decide +kernel
theorem actual0033at20 : fitRange 0 3 3 c0033 20 10 = true := by decide +kernel
theorem actual0033at30 : fitRange 0 3 3 c0033 30 10 = true := by decide +kernel
theorem actual0033at40 : fitRange 0 3 3 c0033 40 10 = true := by decide +kernel
theorem actual0033at50 : fitRange 0 3 3 c0033 50 10 = true := by decide +kernel
theorem actual0033at60 : fitRange 0 3 3 c0033 60 10 = true := by decide +kernel
theorem actual0033at70 : fitRange 0 3 3 c0033 70 10 = true := by decide +kernel
theorem actual0033at80 : fitRange 0 3 3 c0033 80 10 = true := by decide +kernel
theorem actual0033at90 : fitRange 0 3 3 c0033 90 10 = true := by decide +kernel
theorem actual0033at100 : fitRange 0 3 3 c0033 100 10 = true := by decide +kernel
theorem actual0033at110 : fitRange 0 3 3 c0033 110 10 = true := by decide +kernel
theorem actual0033at120 : fitRange 0 3 3 c0033 120 10 = true := by decide +kernel
theorem actual0033at130 : fitRange 0 3 3 c0033 130 10 = true := by decide +kernel
theorem actual0033at140 : fitRange 0 3 3 c0033 140 10 = true := by decide +kernel
theorem actual0033at150 : fitRange 0 3 3 c0033 150 10 = true := by decide +kernel
theorem actual0033at160 : fitRange 0 3 3 c0033 160 10 = true := by decide +kernel
theorem actual0033at170 : fitRange 0 3 3 c0033 170 10 = true := by decide +kernel
theorem actual0033at180 : fitRange 0 3 3 c0033 180 10 = true := by decide +kernel
theorem actual0033at190 : fitRange 0 3 3 c0033 190 10 = true := by decide +kernel
theorem actual0033at200 : fitRange 0 3 3 c0033 200 10 = true := by decide +kernel
theorem actual0033at210 : fitRange 0 3 3 c0033 210 10 = true := by decide +kernel
theorem actual0033at220 : fitRange 0 3 3 c0033 220 10 = true := by decide +kernel
theorem actual0033at230 : fitRange 0 3 3 c0033 230 10 = true := by decide +kernel
theorem actual0033at240 : fitRange 0 3 3 c0033 240 10 = true := by decide +kernel
theorem actual0033at250 : fitRange 0 3 3 c0033 250 10 = true := by decide +kernel
theorem actual0033at260 : fitRange 0 3 3 c0033 260 10 = true := by decide +kernel
theorem actual0033at270 : fitRange 0 3 3 c0033 270 6 = true := by decide +kernel

theorem fitted0033 : Fitted 0 3 3 c0033 := by
  have h : central 0 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0033at0 (fit_append (x:=10) (y:=10) actual0033at10 actual0033at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0033at30 actual0033at40) (fit_append (x:=10) (y:=10) actual0033at50 actual0033at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0033at70 (fit_append (x:=10) (y:=10) actual0033at80 actual0033at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0033at100 actual0033at110) (fit_append (x:=10) (y:=10) actual0033at120 actual0033at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0033at140 (fit_append (x:=10) (y:=10) actual0033at150 actual0033at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0033at170 actual0033at180) (fit_append (x:=10) (y:=10) actual0033at190 actual0033at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0033at210 (fit_append (x:=10) (y:=10) actual0033at220 actual0033at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0033at240 actual0033at250) (fit_append (x:=10) (y:=6) actual0033at260 actual0033at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0033
