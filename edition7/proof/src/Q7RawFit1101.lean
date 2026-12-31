import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1101

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1101at0 : fitRange 11 0 1 c1101 0 10 = true := by decide +kernel
theorem actual1101at10 : fitRange 11 0 1 c1101 10 10 = true := by decide +kernel
theorem actual1101at20 : fitRange 11 0 1 c1101 20 10 = true := by decide +kernel
theorem actual1101at30 : fitRange 11 0 1 c1101 30 10 = true := by decide +kernel
theorem actual1101at40 : fitRange 11 0 1 c1101 40 10 = true := by decide +kernel
theorem actual1101at50 : fitRange 11 0 1 c1101 50 10 = true := by decide +kernel
theorem actual1101at60 : fitRange 11 0 1 c1101 60 10 = true := by decide +kernel
theorem actual1101at70 : fitRange 11 0 1 c1101 70 10 = true := by decide +kernel
theorem actual1101at80 : fitRange 11 0 1 c1101 80 10 = true := by decide +kernel
theorem actual1101at90 : fitRange 11 0 1 c1101 90 10 = true := by decide +kernel
theorem actual1101at100 : fitRange 11 0 1 c1101 100 10 = true := by decide +kernel
theorem actual1101at110 : fitRange 11 0 1 c1101 110 10 = true := by decide +kernel
theorem actual1101at120 : fitRange 11 0 1 c1101 120 10 = true := by decide +kernel
theorem actual1101at130 : fitRange 11 0 1 c1101 130 10 = true := by decide +kernel
theorem actual1101at140 : fitRange 11 0 1 c1101 140 10 = true := by decide +kernel
theorem actual1101at150 : fitRange 11 0 1 c1101 150 10 = true := by decide +kernel
theorem actual1101at160 : fitRange 11 0 1 c1101 160 10 = true := by decide +kernel
theorem actual1101at170 : fitRange 11 0 1 c1101 170 10 = true := by decide +kernel
theorem actual1101at180 : fitRange 11 0 1 c1101 180 10 = true := by decide +kernel
theorem actual1101at190 : fitRange 11 0 1 c1101 190 10 = true := by decide +kernel
theorem actual1101at200 : fitRange 11 0 1 c1101 200 10 = true := by decide +kernel
theorem actual1101at210 : fitRange 11 0 1 c1101 210 10 = true := by decide +kernel
theorem actual1101at220 : fitRange 11 0 1 c1101 220 10 = true := by decide +kernel
theorem actual1101at230 : fitRange 11 0 1 c1101 230 10 = true := by decide +kernel
theorem actual1101at240 : fitRange 11 0 1 c1101 240 10 = true := by decide +kernel
theorem actual1101at250 : fitRange 11 0 1 c1101 250 10 = true := by decide +kernel
theorem actual1101at260 : fitRange 11 0 1 c1101 260 10 = true := by decide +kernel
theorem actual1101at270 : fitRange 11 0 1 c1101 270 10 = true := by decide +kernel
theorem actual1101at280 : fitRange 11 0 1 c1101 280 10 = true := by decide +kernel
theorem actual1101at290 : fitRange 11 0 1 c1101 290 10 = true := by decide +kernel
theorem actual1101at300 : fitRange 11 0 1 c1101 300 10 = true := by decide +kernel
theorem actual1101at310 : fitRange 11 0 1 c1101 310 10 = true := by decide +kernel

theorem fitted1101 : Fitted 11 0 1 c1101 := by
  have h : central 11 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at0 actual1101at10) (fit_append (x:=10) (y:=10) actual1101at20 actual1101at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at40 actual1101at50) (fit_append (x:=10) (y:=10) actual1101at60 actual1101at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at80 actual1101at90) (fit_append (x:=10) (y:=10) actual1101at100 actual1101at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at120 actual1101at130) (fit_append (x:=10) (y:=10) actual1101at140 actual1101at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at160 actual1101at170) (fit_append (x:=10) (y:=10) actual1101at180 actual1101at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at200 actual1101at210) (fit_append (x:=10) (y:=10) actual1101at220 actual1101at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at240 actual1101at250) (fit_append (x:=10) (y:=10) actual1101at260 actual1101at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1101at280 actual1101at290) (fit_append (x:=10) (y:=10) actual1101at300 actual1101at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1101
