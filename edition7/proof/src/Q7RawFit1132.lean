import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1132

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1132at0 : fitRange 11 3 2 c1132 0 10 = true := by decide +kernel
theorem actual1132at10 : fitRange 11 3 2 c1132 10 10 = true := by decide +kernel
theorem actual1132at20 : fitRange 11 3 2 c1132 20 10 = true := by decide +kernel
theorem actual1132at30 : fitRange 11 3 2 c1132 30 10 = true := by decide +kernel
theorem actual1132at40 : fitRange 11 3 2 c1132 40 10 = true := by decide +kernel
theorem actual1132at50 : fitRange 11 3 2 c1132 50 10 = true := by decide +kernel
theorem actual1132at60 : fitRange 11 3 2 c1132 60 10 = true := by decide +kernel
theorem actual1132at70 : fitRange 11 3 2 c1132 70 10 = true := by decide +kernel
theorem actual1132at80 : fitRange 11 3 2 c1132 80 10 = true := by decide +kernel
theorem actual1132at90 : fitRange 11 3 2 c1132 90 10 = true := by decide +kernel
theorem actual1132at100 : fitRange 11 3 2 c1132 100 10 = true := by decide +kernel
theorem actual1132at110 : fitRange 11 3 2 c1132 110 10 = true := by decide +kernel
theorem actual1132at120 : fitRange 11 3 2 c1132 120 10 = true := by decide +kernel
theorem actual1132at130 : fitRange 11 3 2 c1132 130 10 = true := by decide +kernel
theorem actual1132at140 : fitRange 11 3 2 c1132 140 10 = true := by decide +kernel
theorem actual1132at150 : fitRange 11 3 2 c1132 150 10 = true := by decide +kernel
theorem actual1132at160 : fitRange 11 3 2 c1132 160 10 = true := by decide +kernel
theorem actual1132at170 : fitRange 11 3 2 c1132 170 10 = true := by decide +kernel
theorem actual1132at180 : fitRange 11 3 2 c1132 180 10 = true := by decide +kernel
theorem actual1132at190 : fitRange 11 3 2 c1132 190 10 = true := by decide +kernel
theorem actual1132at200 : fitRange 11 3 2 c1132 200 10 = true := by decide +kernel
theorem actual1132at210 : fitRange 11 3 2 c1132 210 10 = true := by decide +kernel
theorem actual1132at220 : fitRange 11 3 2 c1132 220 10 = true := by decide +kernel
theorem actual1132at230 : fitRange 11 3 2 c1132 230 10 = true := by decide +kernel
theorem actual1132at240 : fitRange 11 3 2 c1132 240 10 = true := by decide +kernel
theorem actual1132at250 : fitRange 11 3 2 c1132 250 10 = true := by decide +kernel
theorem actual1132at260 : fitRange 11 3 2 c1132 260 10 = true := by decide +kernel
theorem actual1132at270 : fitRange 11 3 2 c1132 270 10 = true := by decide +kernel
theorem actual1132at280 : fitRange 11 3 2 c1132 280 10 = true := by decide +kernel
theorem actual1132at290 : fitRange 11 3 2 c1132 290 10 = true := by decide +kernel
theorem actual1132at300 : fitRange 11 3 2 c1132 300 10 = true := by decide +kernel
theorem actual1132at310 : fitRange 11 3 2 c1132 310 10 = true := by decide +kernel

theorem fitted1132 : Fitted 11 3 2 c1132 := by
  have h : central 11 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at0 actual1132at10) (fit_append (x:=10) (y:=10) actual1132at20 actual1132at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at40 actual1132at50) (fit_append (x:=10) (y:=10) actual1132at60 actual1132at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at80 actual1132at90) (fit_append (x:=10) (y:=10) actual1132at100 actual1132at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at120 actual1132at130) (fit_append (x:=10) (y:=10) actual1132at140 actual1132at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at160 actual1132at170) (fit_append (x:=10) (y:=10) actual1132at180 actual1132at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at200 actual1132at210) (fit_append (x:=10) (y:=10) actual1132at220 actual1132at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at240 actual1132at250) (fit_append (x:=10) (y:=10) actual1132at260 actual1132at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1132at280 actual1132at290) (fit_append (x:=10) (y:=10) actual1132at300 actual1132at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1132
