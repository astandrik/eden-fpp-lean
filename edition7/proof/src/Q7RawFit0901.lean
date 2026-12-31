import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0901

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0901at0 : fitRange 9 0 1 c0901 0 10 = true := by decide +kernel
theorem actual0901at10 : fitRange 9 0 1 c0901 10 10 = true := by decide +kernel
theorem actual0901at20 : fitRange 9 0 1 c0901 20 10 = true := by decide +kernel
theorem actual0901at30 : fitRange 9 0 1 c0901 30 10 = true := by decide +kernel
theorem actual0901at40 : fitRange 9 0 1 c0901 40 10 = true := by decide +kernel
theorem actual0901at50 : fitRange 9 0 1 c0901 50 10 = true := by decide +kernel
theorem actual0901at60 : fitRange 9 0 1 c0901 60 10 = true := by decide +kernel
theorem actual0901at70 : fitRange 9 0 1 c0901 70 10 = true := by decide +kernel
theorem actual0901at80 : fitRange 9 0 1 c0901 80 10 = true := by decide +kernel
theorem actual0901at90 : fitRange 9 0 1 c0901 90 10 = true := by decide +kernel
theorem actual0901at100 : fitRange 9 0 1 c0901 100 10 = true := by decide +kernel
theorem actual0901at110 : fitRange 9 0 1 c0901 110 10 = true := by decide +kernel
theorem actual0901at120 : fitRange 9 0 1 c0901 120 10 = true := by decide +kernel
theorem actual0901at130 : fitRange 9 0 1 c0901 130 10 = true := by decide +kernel
theorem actual0901at140 : fitRange 9 0 1 c0901 140 10 = true := by decide +kernel
theorem actual0901at150 : fitRange 9 0 1 c0901 150 10 = true := by decide +kernel
theorem actual0901at160 : fitRange 9 0 1 c0901 160 10 = true := by decide +kernel
theorem actual0901at170 : fitRange 9 0 1 c0901 170 10 = true := by decide +kernel
theorem actual0901at180 : fitRange 9 0 1 c0901 180 10 = true := by decide +kernel
theorem actual0901at190 : fitRange 9 0 1 c0901 190 10 = true := by decide +kernel
theorem actual0901at200 : fitRange 9 0 1 c0901 200 10 = true := by decide +kernel
theorem actual0901at210 : fitRange 9 0 1 c0901 210 10 = true := by decide +kernel
theorem actual0901at220 : fitRange 9 0 1 c0901 220 10 = true := by decide +kernel
theorem actual0901at230 : fitRange 9 0 1 c0901 230 10 = true := by decide +kernel
theorem actual0901at240 : fitRange 9 0 1 c0901 240 10 = true := by decide +kernel
theorem actual0901at250 : fitRange 9 0 1 c0901 250 10 = true := by decide +kernel
theorem actual0901at260 : fitRange 9 0 1 c0901 260 10 = true := by decide +kernel
theorem actual0901at270 : fitRange 9 0 1 c0901 270 10 = true := by decide +kernel
theorem actual0901at280 : fitRange 9 0 1 c0901 280 10 = true := by decide +kernel
theorem actual0901at290 : fitRange 9 0 1 c0901 290 10 = true := by decide +kernel
theorem actual0901at300 : fitRange 9 0 1 c0901 300 10 = true := by decide +kernel
theorem actual0901at310 : fitRange 9 0 1 c0901 310 2 = true := by decide +kernel

theorem fitted0901 : Fitted 9 0 1 c0901 := by
  have h : central 9 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at0 actual0901at10) (fit_append (x:=10) (y:=10) actual0901at20 actual0901at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at40 actual0901at50) (fit_append (x:=10) (y:=10) actual0901at60 actual0901at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at80 actual0901at90) (fit_append (x:=10) (y:=10) actual0901at100 actual0901at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at120 actual0901at130) (fit_append (x:=10) (y:=10) actual0901at140 actual0901at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at160 actual0901at170) (fit_append (x:=10) (y:=10) actual0901at180 actual0901at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at200 actual0901at210) (fit_append (x:=10) (y:=10) actual0901at220 actual0901at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0901at240 actual0901at250) (fit_append (x:=10) (y:=10) actual0901at260 actual0901at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0901at280 actual0901at290) (fit_append (x:=10) (y:=2) actual0901at300 actual0901at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0901
