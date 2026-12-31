import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1120

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1120at0 : fitRange 11 2 0 c1120 0 10 = true := by decide +kernel
theorem actual1120at10 : fitRange 11 2 0 c1120 10 10 = true := by decide +kernel
theorem actual1120at20 : fitRange 11 2 0 c1120 20 10 = true := by decide +kernel
theorem actual1120at30 : fitRange 11 2 0 c1120 30 10 = true := by decide +kernel
theorem actual1120at40 : fitRange 11 2 0 c1120 40 10 = true := by decide +kernel
theorem actual1120at50 : fitRange 11 2 0 c1120 50 10 = true := by decide +kernel
theorem actual1120at60 : fitRange 11 2 0 c1120 60 10 = true := by decide +kernel
theorem actual1120at70 : fitRange 11 2 0 c1120 70 10 = true := by decide +kernel
theorem actual1120at80 : fitRange 11 2 0 c1120 80 10 = true := by decide +kernel
theorem actual1120at90 : fitRange 11 2 0 c1120 90 10 = true := by decide +kernel
theorem actual1120at100 : fitRange 11 2 0 c1120 100 10 = true := by decide +kernel
theorem actual1120at110 : fitRange 11 2 0 c1120 110 10 = true := by decide +kernel
theorem actual1120at120 : fitRange 11 2 0 c1120 120 10 = true := by decide +kernel
theorem actual1120at130 : fitRange 11 2 0 c1120 130 10 = true := by decide +kernel
theorem actual1120at140 : fitRange 11 2 0 c1120 140 10 = true := by decide +kernel
theorem actual1120at150 : fitRange 11 2 0 c1120 150 10 = true := by decide +kernel
theorem actual1120at160 : fitRange 11 2 0 c1120 160 10 = true := by decide +kernel
theorem actual1120at170 : fitRange 11 2 0 c1120 170 10 = true := by decide +kernel
theorem actual1120at180 : fitRange 11 2 0 c1120 180 10 = true := by decide +kernel
theorem actual1120at190 : fitRange 11 2 0 c1120 190 10 = true := by decide +kernel
theorem actual1120at200 : fitRange 11 2 0 c1120 200 10 = true := by decide +kernel
theorem actual1120at210 : fitRange 11 2 0 c1120 210 10 = true := by decide +kernel
theorem actual1120at220 : fitRange 11 2 0 c1120 220 10 = true := by decide +kernel
theorem actual1120at230 : fitRange 11 2 0 c1120 230 10 = true := by decide +kernel
theorem actual1120at240 : fitRange 11 2 0 c1120 240 10 = true := by decide +kernel
theorem actual1120at250 : fitRange 11 2 0 c1120 250 10 = true := by decide +kernel
theorem actual1120at260 : fitRange 11 2 0 c1120 260 10 = true := by decide +kernel
theorem actual1120at270 : fitRange 11 2 0 c1120 270 10 = true := by decide +kernel
theorem actual1120at280 : fitRange 11 2 0 c1120 280 10 = true := by decide +kernel
theorem actual1120at290 : fitRange 11 2 0 c1120 290 10 = true := by decide +kernel
theorem actual1120at300 : fitRange 11 2 0 c1120 300 10 = true := by decide +kernel
theorem actual1120at310 : fitRange 11 2 0 c1120 310 10 = true := by decide +kernel

theorem fitted1120 : Fitted 11 2 0 c1120 := by
  have h : central 11 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at0 actual1120at10) (fit_append (x:=10) (y:=10) actual1120at20 actual1120at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at40 actual1120at50) (fit_append (x:=10) (y:=10) actual1120at60 actual1120at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at80 actual1120at90) (fit_append (x:=10) (y:=10) actual1120at100 actual1120at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at120 actual1120at130) (fit_append (x:=10) (y:=10) actual1120at140 actual1120at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at160 actual1120at170) (fit_append (x:=10) (y:=10) actual1120at180 actual1120at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at200 actual1120at210) (fit_append (x:=10) (y:=10) actual1120at220 actual1120at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at240 actual1120at250) (fit_append (x:=10) (y:=10) actual1120at260 actual1120at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1120at280 actual1120at290) (fit_append (x:=10) (y:=10) actual1120at300 actual1120at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1120
