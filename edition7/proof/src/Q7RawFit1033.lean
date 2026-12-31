import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1033

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1033at0 : fitRange 10 3 3 c1033 0 10 = true := by decide +kernel
theorem actual1033at10 : fitRange 10 3 3 c1033 10 10 = true := by decide +kernel
theorem actual1033at20 : fitRange 10 3 3 c1033 20 10 = true := by decide +kernel
theorem actual1033at30 : fitRange 10 3 3 c1033 30 10 = true := by decide +kernel
theorem actual1033at40 : fitRange 10 3 3 c1033 40 10 = true := by decide +kernel
theorem actual1033at50 : fitRange 10 3 3 c1033 50 10 = true := by decide +kernel
theorem actual1033at60 : fitRange 10 3 3 c1033 60 10 = true := by decide +kernel
theorem actual1033at70 : fitRange 10 3 3 c1033 70 10 = true := by decide +kernel
theorem actual1033at80 : fitRange 10 3 3 c1033 80 10 = true := by decide +kernel
theorem actual1033at90 : fitRange 10 3 3 c1033 90 10 = true := by decide +kernel
theorem actual1033at100 : fitRange 10 3 3 c1033 100 10 = true := by decide +kernel
theorem actual1033at110 : fitRange 10 3 3 c1033 110 10 = true := by decide +kernel
theorem actual1033at120 : fitRange 10 3 3 c1033 120 10 = true := by decide +kernel
theorem actual1033at130 : fitRange 10 3 3 c1033 130 10 = true := by decide +kernel
theorem actual1033at140 : fitRange 10 3 3 c1033 140 10 = true := by decide +kernel
theorem actual1033at150 : fitRange 10 3 3 c1033 150 10 = true := by decide +kernel
theorem actual1033at160 : fitRange 10 3 3 c1033 160 10 = true := by decide +kernel
theorem actual1033at170 : fitRange 10 3 3 c1033 170 10 = true := by decide +kernel
theorem actual1033at180 : fitRange 10 3 3 c1033 180 10 = true := by decide +kernel
theorem actual1033at190 : fitRange 10 3 3 c1033 190 10 = true := by decide +kernel
theorem actual1033at200 : fitRange 10 3 3 c1033 200 10 = true := by decide +kernel
theorem actual1033at210 : fitRange 10 3 3 c1033 210 10 = true := by decide +kernel
theorem actual1033at220 : fitRange 10 3 3 c1033 220 10 = true := by decide +kernel
theorem actual1033at230 : fitRange 10 3 3 c1033 230 10 = true := by decide +kernel
theorem actual1033at240 : fitRange 10 3 3 c1033 240 10 = true := by decide +kernel
theorem actual1033at250 : fitRange 10 3 3 c1033 250 10 = true := by decide +kernel
theorem actual1033at260 : fitRange 10 3 3 c1033 260 10 = true := by decide +kernel
theorem actual1033at270 : fitRange 10 3 3 c1033 270 10 = true := by decide +kernel
theorem actual1033at280 : fitRange 10 3 3 c1033 280 10 = true := by decide +kernel
theorem actual1033at290 : fitRange 10 3 3 c1033 290 10 = true := by decide +kernel
theorem actual1033at300 : fitRange 10 3 3 c1033 300 10 = true := by decide +kernel
theorem actual1033at310 : fitRange 10 3 3 c1033 310 6 = true := by decide +kernel

theorem fitted1033 : Fitted 10 3 3 c1033 := by
  have h : central 10 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at0 actual1033at10) (fit_append (x:=10) (y:=10) actual1033at20 actual1033at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at40 actual1033at50) (fit_append (x:=10) (y:=10) actual1033at60 actual1033at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at80 actual1033at90) (fit_append (x:=10) (y:=10) actual1033at100 actual1033at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at120 actual1033at130) (fit_append (x:=10) (y:=10) actual1033at140 actual1033at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at160 actual1033at170) (fit_append (x:=10) (y:=10) actual1033at180 actual1033at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at200 actual1033at210) (fit_append (x:=10) (y:=10) actual1033at220 actual1033at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1033at240 actual1033at250) (fit_append (x:=10) (y:=10) actual1033at260 actual1033at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1033at280 actual1033at290) (fit_append (x:=10) (y:=6) actual1033at300 actual1033at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1033
