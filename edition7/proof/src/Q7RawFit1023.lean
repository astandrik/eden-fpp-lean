import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1023

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1023at0 : fitRange 10 2 3 c1023 0 10 = true := by decide +kernel
theorem actual1023at10 : fitRange 10 2 3 c1023 10 10 = true := by decide +kernel
theorem actual1023at20 : fitRange 10 2 3 c1023 20 10 = true := by decide +kernel
theorem actual1023at30 : fitRange 10 2 3 c1023 30 10 = true := by decide +kernel
theorem actual1023at40 : fitRange 10 2 3 c1023 40 10 = true := by decide +kernel
theorem actual1023at50 : fitRange 10 2 3 c1023 50 10 = true := by decide +kernel
theorem actual1023at60 : fitRange 10 2 3 c1023 60 10 = true := by decide +kernel
theorem actual1023at70 : fitRange 10 2 3 c1023 70 10 = true := by decide +kernel
theorem actual1023at80 : fitRange 10 2 3 c1023 80 10 = true := by decide +kernel
theorem actual1023at90 : fitRange 10 2 3 c1023 90 10 = true := by decide +kernel
theorem actual1023at100 : fitRange 10 2 3 c1023 100 10 = true := by decide +kernel
theorem actual1023at110 : fitRange 10 2 3 c1023 110 10 = true := by decide +kernel
theorem actual1023at120 : fitRange 10 2 3 c1023 120 10 = true := by decide +kernel
theorem actual1023at130 : fitRange 10 2 3 c1023 130 10 = true := by decide +kernel
theorem actual1023at140 : fitRange 10 2 3 c1023 140 10 = true := by decide +kernel
theorem actual1023at150 : fitRange 10 2 3 c1023 150 10 = true := by decide +kernel
theorem actual1023at160 : fitRange 10 2 3 c1023 160 10 = true := by decide +kernel
theorem actual1023at170 : fitRange 10 2 3 c1023 170 10 = true := by decide +kernel
theorem actual1023at180 : fitRange 10 2 3 c1023 180 10 = true := by decide +kernel
theorem actual1023at190 : fitRange 10 2 3 c1023 190 10 = true := by decide +kernel
theorem actual1023at200 : fitRange 10 2 3 c1023 200 10 = true := by decide +kernel
theorem actual1023at210 : fitRange 10 2 3 c1023 210 10 = true := by decide +kernel
theorem actual1023at220 : fitRange 10 2 3 c1023 220 10 = true := by decide +kernel
theorem actual1023at230 : fitRange 10 2 3 c1023 230 10 = true := by decide +kernel
theorem actual1023at240 : fitRange 10 2 3 c1023 240 10 = true := by decide +kernel
theorem actual1023at250 : fitRange 10 2 3 c1023 250 10 = true := by decide +kernel
theorem actual1023at260 : fitRange 10 2 3 c1023 260 10 = true := by decide +kernel
theorem actual1023at270 : fitRange 10 2 3 c1023 270 10 = true := by decide +kernel
theorem actual1023at280 : fitRange 10 2 3 c1023 280 10 = true := by decide +kernel
theorem actual1023at290 : fitRange 10 2 3 c1023 290 10 = true := by decide +kernel
theorem actual1023at300 : fitRange 10 2 3 c1023 300 10 = true := by decide +kernel
theorem actual1023at310 : fitRange 10 2 3 c1023 310 6 = true := by decide +kernel

theorem fitted1023 : Fitted 10 2 3 c1023 := by
  have h : central 10 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at0 actual1023at10) (fit_append (x:=10) (y:=10) actual1023at20 actual1023at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at40 actual1023at50) (fit_append (x:=10) (y:=10) actual1023at60 actual1023at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at80 actual1023at90) (fit_append (x:=10) (y:=10) actual1023at100 actual1023at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at120 actual1023at130) (fit_append (x:=10) (y:=10) actual1023at140 actual1023at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at160 actual1023at170) (fit_append (x:=10) (y:=10) actual1023at180 actual1023at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at200 actual1023at210) (fit_append (x:=10) (y:=10) actual1023at220 actual1023at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1023at240 actual1023at250) (fit_append (x:=10) (y:=10) actual1023at260 actual1023at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1023at280 actual1023at290) (fit_append (x:=10) (y:=6) actual1023at300 actual1023at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1023
