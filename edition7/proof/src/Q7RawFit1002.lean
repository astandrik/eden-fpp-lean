import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1002

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1002at0 : fitRange 10 0 2 c1002 0 10 = true := by decide +kernel
theorem actual1002at10 : fitRange 10 0 2 c1002 10 10 = true := by decide +kernel
theorem actual1002at20 : fitRange 10 0 2 c1002 20 10 = true := by decide +kernel
theorem actual1002at30 : fitRange 10 0 2 c1002 30 10 = true := by decide +kernel
theorem actual1002at40 : fitRange 10 0 2 c1002 40 10 = true := by decide +kernel
theorem actual1002at50 : fitRange 10 0 2 c1002 50 10 = true := by decide +kernel
theorem actual1002at60 : fitRange 10 0 2 c1002 60 10 = true := by decide +kernel
theorem actual1002at70 : fitRange 10 0 2 c1002 70 10 = true := by decide +kernel
theorem actual1002at80 : fitRange 10 0 2 c1002 80 10 = true := by decide +kernel
theorem actual1002at90 : fitRange 10 0 2 c1002 90 10 = true := by decide +kernel
theorem actual1002at100 : fitRange 10 0 2 c1002 100 10 = true := by decide +kernel
theorem actual1002at110 : fitRange 10 0 2 c1002 110 10 = true := by decide +kernel
theorem actual1002at120 : fitRange 10 0 2 c1002 120 10 = true := by decide +kernel
theorem actual1002at130 : fitRange 10 0 2 c1002 130 10 = true := by decide +kernel
theorem actual1002at140 : fitRange 10 0 2 c1002 140 10 = true := by decide +kernel
theorem actual1002at150 : fitRange 10 0 2 c1002 150 10 = true := by decide +kernel
theorem actual1002at160 : fitRange 10 0 2 c1002 160 10 = true := by decide +kernel
theorem actual1002at170 : fitRange 10 0 2 c1002 170 10 = true := by decide +kernel
theorem actual1002at180 : fitRange 10 0 2 c1002 180 10 = true := by decide +kernel
theorem actual1002at190 : fitRange 10 0 2 c1002 190 10 = true := by decide +kernel
theorem actual1002at200 : fitRange 10 0 2 c1002 200 10 = true := by decide +kernel
theorem actual1002at210 : fitRange 10 0 2 c1002 210 10 = true := by decide +kernel
theorem actual1002at220 : fitRange 10 0 2 c1002 220 10 = true := by decide +kernel
theorem actual1002at230 : fitRange 10 0 2 c1002 230 10 = true := by decide +kernel
theorem actual1002at240 : fitRange 10 0 2 c1002 240 10 = true := by decide +kernel
theorem actual1002at250 : fitRange 10 0 2 c1002 250 10 = true := by decide +kernel
theorem actual1002at260 : fitRange 10 0 2 c1002 260 10 = true := by decide +kernel
theorem actual1002at270 : fitRange 10 0 2 c1002 270 10 = true := by decide +kernel
theorem actual1002at280 : fitRange 10 0 2 c1002 280 10 = true := by decide +kernel
theorem actual1002at290 : fitRange 10 0 2 c1002 290 10 = true := by decide +kernel
theorem actual1002at300 : fitRange 10 0 2 c1002 300 10 = true := by decide +kernel
theorem actual1002at310 : fitRange 10 0 2 c1002 310 6 = true := by decide +kernel

theorem fitted1002 : Fitted 10 0 2 c1002 := by
  have h : central 10 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at0 actual1002at10) (fit_append (x:=10) (y:=10) actual1002at20 actual1002at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at40 actual1002at50) (fit_append (x:=10) (y:=10) actual1002at60 actual1002at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at80 actual1002at90) (fit_append (x:=10) (y:=10) actual1002at100 actual1002at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at120 actual1002at130) (fit_append (x:=10) (y:=10) actual1002at140 actual1002at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at160 actual1002at170) (fit_append (x:=10) (y:=10) actual1002at180 actual1002at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at200 actual1002at210) (fit_append (x:=10) (y:=10) actual1002at220 actual1002at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1002at240 actual1002at250) (fit_append (x:=10) (y:=10) actual1002at260 actual1002at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1002at280 actual1002at290) (fit_append (x:=10) (y:=6) actual1002at300 actual1002at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1002
