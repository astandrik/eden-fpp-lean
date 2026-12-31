import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1010

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1010at0 : fitRange 10 1 0 c1010 0 10 = true := by decide +kernel
theorem actual1010at10 : fitRange 10 1 0 c1010 10 10 = true := by decide +kernel
theorem actual1010at20 : fitRange 10 1 0 c1010 20 10 = true := by decide +kernel
theorem actual1010at30 : fitRange 10 1 0 c1010 30 10 = true := by decide +kernel
theorem actual1010at40 : fitRange 10 1 0 c1010 40 10 = true := by decide +kernel
theorem actual1010at50 : fitRange 10 1 0 c1010 50 10 = true := by decide +kernel
theorem actual1010at60 : fitRange 10 1 0 c1010 60 10 = true := by decide +kernel
theorem actual1010at70 : fitRange 10 1 0 c1010 70 10 = true := by decide +kernel
theorem actual1010at80 : fitRange 10 1 0 c1010 80 10 = true := by decide +kernel
theorem actual1010at90 : fitRange 10 1 0 c1010 90 10 = true := by decide +kernel
theorem actual1010at100 : fitRange 10 1 0 c1010 100 10 = true := by decide +kernel
theorem actual1010at110 : fitRange 10 1 0 c1010 110 10 = true := by decide +kernel
theorem actual1010at120 : fitRange 10 1 0 c1010 120 10 = true := by decide +kernel
theorem actual1010at130 : fitRange 10 1 0 c1010 130 10 = true := by decide +kernel
theorem actual1010at140 : fitRange 10 1 0 c1010 140 10 = true := by decide +kernel
theorem actual1010at150 : fitRange 10 1 0 c1010 150 10 = true := by decide +kernel
theorem actual1010at160 : fitRange 10 1 0 c1010 160 10 = true := by decide +kernel
theorem actual1010at170 : fitRange 10 1 0 c1010 170 10 = true := by decide +kernel
theorem actual1010at180 : fitRange 10 1 0 c1010 180 10 = true := by decide +kernel
theorem actual1010at190 : fitRange 10 1 0 c1010 190 10 = true := by decide +kernel
theorem actual1010at200 : fitRange 10 1 0 c1010 200 10 = true := by decide +kernel
theorem actual1010at210 : fitRange 10 1 0 c1010 210 10 = true := by decide +kernel
theorem actual1010at220 : fitRange 10 1 0 c1010 220 10 = true := by decide +kernel
theorem actual1010at230 : fitRange 10 1 0 c1010 230 10 = true := by decide +kernel
theorem actual1010at240 : fitRange 10 1 0 c1010 240 10 = true := by decide +kernel
theorem actual1010at250 : fitRange 10 1 0 c1010 250 10 = true := by decide +kernel
theorem actual1010at260 : fitRange 10 1 0 c1010 260 10 = true := by decide +kernel
theorem actual1010at270 : fitRange 10 1 0 c1010 270 10 = true := by decide +kernel
theorem actual1010at280 : fitRange 10 1 0 c1010 280 10 = true := by decide +kernel
theorem actual1010at290 : fitRange 10 1 0 c1010 290 10 = true := by decide +kernel
theorem actual1010at300 : fitRange 10 1 0 c1010 300 10 = true := by decide +kernel
theorem actual1010at310 : fitRange 10 1 0 c1010 310 6 = true := by decide +kernel

theorem fitted1010 : Fitted 10 1 0 c1010 := by
  have h : central 10 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at0 actual1010at10) (fit_append (x:=10) (y:=10) actual1010at20 actual1010at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at40 actual1010at50) (fit_append (x:=10) (y:=10) actual1010at60 actual1010at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at80 actual1010at90) (fit_append (x:=10) (y:=10) actual1010at100 actual1010at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at120 actual1010at130) (fit_append (x:=10) (y:=10) actual1010at140 actual1010at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at160 actual1010at170) (fit_append (x:=10) (y:=10) actual1010at180 actual1010at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at200 actual1010at210) (fit_append (x:=10) (y:=10) actual1010at220 actual1010at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1010at240 actual1010at250) (fit_append (x:=10) (y:=10) actual1010at260 actual1010at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1010at280 actual1010at290) (fit_append (x:=10) (y:=6) actual1010at300 actual1010at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1010
