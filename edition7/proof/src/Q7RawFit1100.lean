import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1100

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1100at0 : fitRange 11 0 0 c1100 0 10 = true := by decide +kernel
theorem actual1100at10 : fitRange 11 0 0 c1100 10 10 = true := by decide +kernel
theorem actual1100at20 : fitRange 11 0 0 c1100 20 10 = true := by decide +kernel
theorem actual1100at30 : fitRange 11 0 0 c1100 30 10 = true := by decide +kernel
theorem actual1100at40 : fitRange 11 0 0 c1100 40 10 = true := by decide +kernel
theorem actual1100at50 : fitRange 11 0 0 c1100 50 10 = true := by decide +kernel
theorem actual1100at60 : fitRange 11 0 0 c1100 60 10 = true := by decide +kernel
theorem actual1100at70 : fitRange 11 0 0 c1100 70 10 = true := by decide +kernel
theorem actual1100at80 : fitRange 11 0 0 c1100 80 10 = true := by decide +kernel
theorem actual1100at90 : fitRange 11 0 0 c1100 90 10 = true := by decide +kernel
theorem actual1100at100 : fitRange 11 0 0 c1100 100 10 = true := by decide +kernel
theorem actual1100at110 : fitRange 11 0 0 c1100 110 10 = true := by decide +kernel
theorem actual1100at120 : fitRange 11 0 0 c1100 120 10 = true := by decide +kernel
theorem actual1100at130 : fitRange 11 0 0 c1100 130 10 = true := by decide +kernel
theorem actual1100at140 : fitRange 11 0 0 c1100 140 10 = true := by decide +kernel
theorem actual1100at150 : fitRange 11 0 0 c1100 150 10 = true := by decide +kernel
theorem actual1100at160 : fitRange 11 0 0 c1100 160 10 = true := by decide +kernel
theorem actual1100at170 : fitRange 11 0 0 c1100 170 10 = true := by decide +kernel
theorem actual1100at180 : fitRange 11 0 0 c1100 180 10 = true := by decide +kernel
theorem actual1100at190 : fitRange 11 0 0 c1100 190 10 = true := by decide +kernel
theorem actual1100at200 : fitRange 11 0 0 c1100 200 10 = true := by decide +kernel
theorem actual1100at210 : fitRange 11 0 0 c1100 210 10 = true := by decide +kernel
theorem actual1100at220 : fitRange 11 0 0 c1100 220 10 = true := by decide +kernel
theorem actual1100at230 : fitRange 11 0 0 c1100 230 10 = true := by decide +kernel
theorem actual1100at240 : fitRange 11 0 0 c1100 240 10 = true := by decide +kernel
theorem actual1100at250 : fitRange 11 0 0 c1100 250 10 = true := by decide +kernel
theorem actual1100at260 : fitRange 11 0 0 c1100 260 10 = true := by decide +kernel
theorem actual1100at270 : fitRange 11 0 0 c1100 270 10 = true := by decide +kernel
theorem actual1100at280 : fitRange 11 0 0 c1100 280 10 = true := by decide +kernel
theorem actual1100at290 : fitRange 11 0 0 c1100 290 10 = true := by decide +kernel
theorem actual1100at300 : fitRange 11 0 0 c1100 300 10 = true := by decide +kernel
theorem actual1100at310 : fitRange 11 0 0 c1100 310 10 = true := by decide +kernel

theorem fitted1100 : Fitted 11 0 0 c1100 := by
  have h : central 11 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at0 actual1100at10) (fit_append (x:=10) (y:=10) actual1100at20 actual1100at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at40 actual1100at50) (fit_append (x:=10) (y:=10) actual1100at60 actual1100at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at80 actual1100at90) (fit_append (x:=10) (y:=10) actual1100at100 actual1100at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at120 actual1100at130) (fit_append (x:=10) (y:=10) actual1100at140 actual1100at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at160 actual1100at170) (fit_append (x:=10) (y:=10) actual1100at180 actual1100at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at200 actual1100at210) (fit_append (x:=10) (y:=10) actual1100at220 actual1100at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at240 actual1100at250) (fit_append (x:=10) (y:=10) actual1100at260 actual1100at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1100at280 actual1100at290) (fit_append (x:=10) (y:=10) actual1100at300 actual1100at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1100
