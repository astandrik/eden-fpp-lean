import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1012

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1012at0 : fitRange 10 1 2 c1012 0 10 = true := by decide +kernel
theorem actual1012at10 : fitRange 10 1 2 c1012 10 10 = true := by decide +kernel
theorem actual1012at20 : fitRange 10 1 2 c1012 20 10 = true := by decide +kernel
theorem actual1012at30 : fitRange 10 1 2 c1012 30 10 = true := by decide +kernel
theorem actual1012at40 : fitRange 10 1 2 c1012 40 10 = true := by decide +kernel
theorem actual1012at50 : fitRange 10 1 2 c1012 50 10 = true := by decide +kernel
theorem actual1012at60 : fitRange 10 1 2 c1012 60 10 = true := by decide +kernel
theorem actual1012at70 : fitRange 10 1 2 c1012 70 10 = true := by decide +kernel
theorem actual1012at80 : fitRange 10 1 2 c1012 80 10 = true := by decide +kernel
theorem actual1012at90 : fitRange 10 1 2 c1012 90 10 = true := by decide +kernel
theorem actual1012at100 : fitRange 10 1 2 c1012 100 10 = true := by decide +kernel
theorem actual1012at110 : fitRange 10 1 2 c1012 110 10 = true := by decide +kernel
theorem actual1012at120 : fitRange 10 1 2 c1012 120 10 = true := by decide +kernel
theorem actual1012at130 : fitRange 10 1 2 c1012 130 10 = true := by decide +kernel
theorem actual1012at140 : fitRange 10 1 2 c1012 140 10 = true := by decide +kernel
theorem actual1012at150 : fitRange 10 1 2 c1012 150 10 = true := by decide +kernel
theorem actual1012at160 : fitRange 10 1 2 c1012 160 10 = true := by decide +kernel
theorem actual1012at170 : fitRange 10 1 2 c1012 170 10 = true := by decide +kernel
theorem actual1012at180 : fitRange 10 1 2 c1012 180 10 = true := by decide +kernel
theorem actual1012at190 : fitRange 10 1 2 c1012 190 10 = true := by decide +kernel
theorem actual1012at200 : fitRange 10 1 2 c1012 200 10 = true := by decide +kernel
theorem actual1012at210 : fitRange 10 1 2 c1012 210 10 = true := by decide +kernel
theorem actual1012at220 : fitRange 10 1 2 c1012 220 10 = true := by decide +kernel
theorem actual1012at230 : fitRange 10 1 2 c1012 230 10 = true := by decide +kernel
theorem actual1012at240 : fitRange 10 1 2 c1012 240 10 = true := by decide +kernel
theorem actual1012at250 : fitRange 10 1 2 c1012 250 10 = true := by decide +kernel
theorem actual1012at260 : fitRange 10 1 2 c1012 260 10 = true := by decide +kernel
theorem actual1012at270 : fitRange 10 1 2 c1012 270 10 = true := by decide +kernel
theorem actual1012at280 : fitRange 10 1 2 c1012 280 10 = true := by decide +kernel
theorem actual1012at290 : fitRange 10 1 2 c1012 290 10 = true := by decide +kernel
theorem actual1012at300 : fitRange 10 1 2 c1012 300 10 = true := by decide +kernel
theorem actual1012at310 : fitRange 10 1 2 c1012 310 6 = true := by decide +kernel

theorem fitted1012 : Fitted 10 1 2 c1012 := by
  have h : central 10 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at0 actual1012at10) (fit_append (x:=10) (y:=10) actual1012at20 actual1012at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at40 actual1012at50) (fit_append (x:=10) (y:=10) actual1012at60 actual1012at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at80 actual1012at90) (fit_append (x:=10) (y:=10) actual1012at100 actual1012at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at120 actual1012at130) (fit_append (x:=10) (y:=10) actual1012at140 actual1012at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at160 actual1012at170) (fit_append (x:=10) (y:=10) actual1012at180 actual1012at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at200 actual1012at210) (fit_append (x:=10) (y:=10) actual1012at220 actual1012at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1012at240 actual1012at250) (fit_append (x:=10) (y:=10) actual1012at260 actual1012at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1012at280 actual1012at290) (fit_append (x:=10) (y:=6) actual1012at300 actual1012at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1012
