import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1011

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1011at0 : fitRange 10 1 1 c1011 0 10 = true := by decide +kernel
theorem actual1011at10 : fitRange 10 1 1 c1011 10 10 = true := by decide +kernel
theorem actual1011at20 : fitRange 10 1 1 c1011 20 10 = true := by decide +kernel
theorem actual1011at30 : fitRange 10 1 1 c1011 30 10 = true := by decide +kernel
theorem actual1011at40 : fitRange 10 1 1 c1011 40 10 = true := by decide +kernel
theorem actual1011at50 : fitRange 10 1 1 c1011 50 10 = true := by decide +kernel
theorem actual1011at60 : fitRange 10 1 1 c1011 60 10 = true := by decide +kernel
theorem actual1011at70 : fitRange 10 1 1 c1011 70 10 = true := by decide +kernel
theorem actual1011at80 : fitRange 10 1 1 c1011 80 10 = true := by decide +kernel
theorem actual1011at90 : fitRange 10 1 1 c1011 90 10 = true := by decide +kernel
theorem actual1011at100 : fitRange 10 1 1 c1011 100 10 = true := by decide +kernel
theorem actual1011at110 : fitRange 10 1 1 c1011 110 10 = true := by decide +kernel
theorem actual1011at120 : fitRange 10 1 1 c1011 120 10 = true := by decide +kernel
theorem actual1011at130 : fitRange 10 1 1 c1011 130 10 = true := by decide +kernel
theorem actual1011at140 : fitRange 10 1 1 c1011 140 10 = true := by decide +kernel
theorem actual1011at150 : fitRange 10 1 1 c1011 150 10 = true := by decide +kernel
theorem actual1011at160 : fitRange 10 1 1 c1011 160 10 = true := by decide +kernel
theorem actual1011at170 : fitRange 10 1 1 c1011 170 10 = true := by decide +kernel
theorem actual1011at180 : fitRange 10 1 1 c1011 180 10 = true := by decide +kernel
theorem actual1011at190 : fitRange 10 1 1 c1011 190 10 = true := by decide +kernel
theorem actual1011at200 : fitRange 10 1 1 c1011 200 10 = true := by decide +kernel
theorem actual1011at210 : fitRange 10 1 1 c1011 210 10 = true := by decide +kernel
theorem actual1011at220 : fitRange 10 1 1 c1011 220 10 = true := by decide +kernel
theorem actual1011at230 : fitRange 10 1 1 c1011 230 10 = true := by decide +kernel
theorem actual1011at240 : fitRange 10 1 1 c1011 240 10 = true := by decide +kernel
theorem actual1011at250 : fitRange 10 1 1 c1011 250 10 = true := by decide +kernel
theorem actual1011at260 : fitRange 10 1 1 c1011 260 10 = true := by decide +kernel
theorem actual1011at270 : fitRange 10 1 1 c1011 270 10 = true := by decide +kernel
theorem actual1011at280 : fitRange 10 1 1 c1011 280 10 = true := by decide +kernel
theorem actual1011at290 : fitRange 10 1 1 c1011 290 10 = true := by decide +kernel
theorem actual1011at300 : fitRange 10 1 1 c1011 300 10 = true := by decide +kernel
theorem actual1011at310 : fitRange 10 1 1 c1011 310 6 = true := by decide +kernel

theorem fitted1011 : Fitted 10 1 1 c1011 := by
  have h : central 10 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at0 actual1011at10) (fit_append (x:=10) (y:=10) actual1011at20 actual1011at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at40 actual1011at50) (fit_append (x:=10) (y:=10) actual1011at60 actual1011at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at80 actual1011at90) (fit_append (x:=10) (y:=10) actual1011at100 actual1011at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at120 actual1011at130) (fit_append (x:=10) (y:=10) actual1011at140 actual1011at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at160 actual1011at170) (fit_append (x:=10) (y:=10) actual1011at180 actual1011at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at200 actual1011at210) (fit_append (x:=10) (y:=10) actual1011at220 actual1011at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1011at240 actual1011at250) (fit_append (x:=10) (y:=10) actual1011at260 actual1011at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1011at280 actual1011at290) (fit_append (x:=10) (y:=6) actual1011at300 actual1011at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1011
