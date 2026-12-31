import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1121

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1121at0 : fitRange 11 2 1 c1121 0 10 = true := by decide +kernel
theorem actual1121at10 : fitRange 11 2 1 c1121 10 10 = true := by decide +kernel
theorem actual1121at20 : fitRange 11 2 1 c1121 20 10 = true := by decide +kernel
theorem actual1121at30 : fitRange 11 2 1 c1121 30 10 = true := by decide +kernel
theorem actual1121at40 : fitRange 11 2 1 c1121 40 10 = true := by decide +kernel
theorem actual1121at50 : fitRange 11 2 1 c1121 50 10 = true := by decide +kernel
theorem actual1121at60 : fitRange 11 2 1 c1121 60 10 = true := by decide +kernel
theorem actual1121at70 : fitRange 11 2 1 c1121 70 10 = true := by decide +kernel
theorem actual1121at80 : fitRange 11 2 1 c1121 80 10 = true := by decide +kernel
theorem actual1121at90 : fitRange 11 2 1 c1121 90 10 = true := by decide +kernel
theorem actual1121at100 : fitRange 11 2 1 c1121 100 10 = true := by decide +kernel
theorem actual1121at110 : fitRange 11 2 1 c1121 110 10 = true := by decide +kernel
theorem actual1121at120 : fitRange 11 2 1 c1121 120 10 = true := by decide +kernel
theorem actual1121at130 : fitRange 11 2 1 c1121 130 10 = true := by decide +kernel
theorem actual1121at140 : fitRange 11 2 1 c1121 140 10 = true := by decide +kernel
theorem actual1121at150 : fitRange 11 2 1 c1121 150 10 = true := by decide +kernel
theorem actual1121at160 : fitRange 11 2 1 c1121 160 10 = true := by decide +kernel
theorem actual1121at170 : fitRange 11 2 1 c1121 170 10 = true := by decide +kernel
theorem actual1121at180 : fitRange 11 2 1 c1121 180 10 = true := by decide +kernel
theorem actual1121at190 : fitRange 11 2 1 c1121 190 10 = true := by decide +kernel
theorem actual1121at200 : fitRange 11 2 1 c1121 200 10 = true := by decide +kernel
theorem actual1121at210 : fitRange 11 2 1 c1121 210 10 = true := by decide +kernel
theorem actual1121at220 : fitRange 11 2 1 c1121 220 10 = true := by decide +kernel
theorem actual1121at230 : fitRange 11 2 1 c1121 230 10 = true := by decide +kernel
theorem actual1121at240 : fitRange 11 2 1 c1121 240 10 = true := by decide +kernel
theorem actual1121at250 : fitRange 11 2 1 c1121 250 10 = true := by decide +kernel
theorem actual1121at260 : fitRange 11 2 1 c1121 260 10 = true := by decide +kernel
theorem actual1121at270 : fitRange 11 2 1 c1121 270 10 = true := by decide +kernel
theorem actual1121at280 : fitRange 11 2 1 c1121 280 10 = true := by decide +kernel
theorem actual1121at290 : fitRange 11 2 1 c1121 290 10 = true := by decide +kernel
theorem actual1121at300 : fitRange 11 2 1 c1121 300 10 = true := by decide +kernel
theorem actual1121at310 : fitRange 11 2 1 c1121 310 10 = true := by decide +kernel

theorem fitted1121 : Fitted 11 2 1 c1121 := by
  have h : central 11 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at0 actual1121at10) (fit_append (x:=10) (y:=10) actual1121at20 actual1121at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at40 actual1121at50) (fit_append (x:=10) (y:=10) actual1121at60 actual1121at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at80 actual1121at90) (fit_append (x:=10) (y:=10) actual1121at100 actual1121at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at120 actual1121at130) (fit_append (x:=10) (y:=10) actual1121at140 actual1121at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at160 actual1121at170) (fit_append (x:=10) (y:=10) actual1121at180 actual1121at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at200 actual1121at210) (fit_append (x:=10) (y:=10) actual1121at220 actual1121at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at240 actual1121at250) (fit_append (x:=10) (y:=10) actual1121at260 actual1121at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1121at280 actual1121at290) (fit_append (x:=10) (y:=10) actual1121at300 actual1121at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1121
