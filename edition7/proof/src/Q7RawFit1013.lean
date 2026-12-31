import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1013

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1013at0 : fitRange 10 1 3 c1013 0 10 = true := by decide +kernel
theorem actual1013at10 : fitRange 10 1 3 c1013 10 10 = true := by decide +kernel
theorem actual1013at20 : fitRange 10 1 3 c1013 20 10 = true := by decide +kernel
theorem actual1013at30 : fitRange 10 1 3 c1013 30 10 = true := by decide +kernel
theorem actual1013at40 : fitRange 10 1 3 c1013 40 10 = true := by decide +kernel
theorem actual1013at50 : fitRange 10 1 3 c1013 50 10 = true := by decide +kernel
theorem actual1013at60 : fitRange 10 1 3 c1013 60 10 = true := by decide +kernel
theorem actual1013at70 : fitRange 10 1 3 c1013 70 10 = true := by decide +kernel
theorem actual1013at80 : fitRange 10 1 3 c1013 80 10 = true := by decide +kernel
theorem actual1013at90 : fitRange 10 1 3 c1013 90 10 = true := by decide +kernel
theorem actual1013at100 : fitRange 10 1 3 c1013 100 10 = true := by decide +kernel
theorem actual1013at110 : fitRange 10 1 3 c1013 110 10 = true := by decide +kernel
theorem actual1013at120 : fitRange 10 1 3 c1013 120 10 = true := by decide +kernel
theorem actual1013at130 : fitRange 10 1 3 c1013 130 10 = true := by decide +kernel
theorem actual1013at140 : fitRange 10 1 3 c1013 140 10 = true := by decide +kernel
theorem actual1013at150 : fitRange 10 1 3 c1013 150 10 = true := by decide +kernel
theorem actual1013at160 : fitRange 10 1 3 c1013 160 10 = true := by decide +kernel
theorem actual1013at170 : fitRange 10 1 3 c1013 170 10 = true := by decide +kernel
theorem actual1013at180 : fitRange 10 1 3 c1013 180 10 = true := by decide +kernel
theorem actual1013at190 : fitRange 10 1 3 c1013 190 10 = true := by decide +kernel
theorem actual1013at200 : fitRange 10 1 3 c1013 200 10 = true := by decide +kernel
theorem actual1013at210 : fitRange 10 1 3 c1013 210 10 = true := by decide +kernel
theorem actual1013at220 : fitRange 10 1 3 c1013 220 10 = true := by decide +kernel
theorem actual1013at230 : fitRange 10 1 3 c1013 230 10 = true := by decide +kernel
theorem actual1013at240 : fitRange 10 1 3 c1013 240 10 = true := by decide +kernel
theorem actual1013at250 : fitRange 10 1 3 c1013 250 10 = true := by decide +kernel
theorem actual1013at260 : fitRange 10 1 3 c1013 260 10 = true := by decide +kernel
theorem actual1013at270 : fitRange 10 1 3 c1013 270 10 = true := by decide +kernel
theorem actual1013at280 : fitRange 10 1 3 c1013 280 10 = true := by decide +kernel
theorem actual1013at290 : fitRange 10 1 3 c1013 290 10 = true := by decide +kernel
theorem actual1013at300 : fitRange 10 1 3 c1013 300 10 = true := by decide +kernel
theorem actual1013at310 : fitRange 10 1 3 c1013 310 6 = true := by decide +kernel

theorem fitted1013 : Fitted 10 1 3 c1013 := by
  have h : central 10 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at0 actual1013at10) (fit_append (x:=10) (y:=10) actual1013at20 actual1013at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at40 actual1013at50) (fit_append (x:=10) (y:=10) actual1013at60 actual1013at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at80 actual1013at90) (fit_append (x:=10) (y:=10) actual1013at100 actual1013at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at120 actual1013at130) (fit_append (x:=10) (y:=10) actual1013at140 actual1013at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at160 actual1013at170) (fit_append (x:=10) (y:=10) actual1013at180 actual1013at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at200 actual1013at210) (fit_append (x:=10) (y:=10) actual1013at220 actual1013at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1013at240 actual1013at250) (fit_append (x:=10) (y:=10) actual1013at260 actual1013at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1013at280 actual1013at290) (fit_append (x:=10) (y:=6) actual1013at300 actual1013at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1013
