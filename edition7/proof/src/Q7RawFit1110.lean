import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1110

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1110at0 : fitRange 11 1 0 c1110 0 10 = true := by decide +kernel
theorem actual1110at10 : fitRange 11 1 0 c1110 10 10 = true := by decide +kernel
theorem actual1110at20 : fitRange 11 1 0 c1110 20 10 = true := by decide +kernel
theorem actual1110at30 : fitRange 11 1 0 c1110 30 10 = true := by decide +kernel
theorem actual1110at40 : fitRange 11 1 0 c1110 40 10 = true := by decide +kernel
theorem actual1110at50 : fitRange 11 1 0 c1110 50 10 = true := by decide +kernel
theorem actual1110at60 : fitRange 11 1 0 c1110 60 10 = true := by decide +kernel
theorem actual1110at70 : fitRange 11 1 0 c1110 70 10 = true := by decide +kernel
theorem actual1110at80 : fitRange 11 1 0 c1110 80 10 = true := by decide +kernel
theorem actual1110at90 : fitRange 11 1 0 c1110 90 10 = true := by decide +kernel
theorem actual1110at100 : fitRange 11 1 0 c1110 100 10 = true := by decide +kernel
theorem actual1110at110 : fitRange 11 1 0 c1110 110 10 = true := by decide +kernel
theorem actual1110at120 : fitRange 11 1 0 c1110 120 10 = true := by decide +kernel
theorem actual1110at130 : fitRange 11 1 0 c1110 130 10 = true := by decide +kernel
theorem actual1110at140 : fitRange 11 1 0 c1110 140 10 = true := by decide +kernel
theorem actual1110at150 : fitRange 11 1 0 c1110 150 10 = true := by decide +kernel
theorem actual1110at160 : fitRange 11 1 0 c1110 160 10 = true := by decide +kernel
theorem actual1110at170 : fitRange 11 1 0 c1110 170 10 = true := by decide +kernel
theorem actual1110at180 : fitRange 11 1 0 c1110 180 10 = true := by decide +kernel
theorem actual1110at190 : fitRange 11 1 0 c1110 190 10 = true := by decide +kernel
theorem actual1110at200 : fitRange 11 1 0 c1110 200 10 = true := by decide +kernel
theorem actual1110at210 : fitRange 11 1 0 c1110 210 10 = true := by decide +kernel
theorem actual1110at220 : fitRange 11 1 0 c1110 220 10 = true := by decide +kernel
theorem actual1110at230 : fitRange 11 1 0 c1110 230 10 = true := by decide +kernel
theorem actual1110at240 : fitRange 11 1 0 c1110 240 10 = true := by decide +kernel
theorem actual1110at250 : fitRange 11 1 0 c1110 250 10 = true := by decide +kernel
theorem actual1110at260 : fitRange 11 1 0 c1110 260 10 = true := by decide +kernel
theorem actual1110at270 : fitRange 11 1 0 c1110 270 10 = true := by decide +kernel
theorem actual1110at280 : fitRange 11 1 0 c1110 280 10 = true := by decide +kernel
theorem actual1110at290 : fitRange 11 1 0 c1110 290 10 = true := by decide +kernel
theorem actual1110at300 : fitRange 11 1 0 c1110 300 10 = true := by decide +kernel
theorem actual1110at310 : fitRange 11 1 0 c1110 310 10 = true := by decide +kernel

theorem fitted1110 : Fitted 11 1 0 c1110 := by
  have h : central 11 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at0 actual1110at10) (fit_append (x:=10) (y:=10) actual1110at20 actual1110at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at40 actual1110at50) (fit_append (x:=10) (y:=10) actual1110at60 actual1110at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at80 actual1110at90) (fit_append (x:=10) (y:=10) actual1110at100 actual1110at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at120 actual1110at130) (fit_append (x:=10) (y:=10) actual1110at140 actual1110at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at160 actual1110at170) (fit_append (x:=10) (y:=10) actual1110at180 actual1110at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at200 actual1110at210) (fit_append (x:=10) (y:=10) actual1110at220 actual1110at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at240 actual1110at250) (fit_append (x:=10) (y:=10) actual1110at260 actual1110at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1110at280 actual1110at290) (fit_append (x:=10) (y:=10) actual1110at300 actual1110at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1110
