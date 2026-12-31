import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1133

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1133at0 : fitRange 11 3 3 c1133 0 10 = true := by decide +kernel
theorem actual1133at10 : fitRange 11 3 3 c1133 10 10 = true := by decide +kernel
theorem actual1133at20 : fitRange 11 3 3 c1133 20 10 = true := by decide +kernel
theorem actual1133at30 : fitRange 11 3 3 c1133 30 10 = true := by decide +kernel
theorem actual1133at40 : fitRange 11 3 3 c1133 40 10 = true := by decide +kernel
theorem actual1133at50 : fitRange 11 3 3 c1133 50 10 = true := by decide +kernel
theorem actual1133at60 : fitRange 11 3 3 c1133 60 10 = true := by decide +kernel
theorem actual1133at70 : fitRange 11 3 3 c1133 70 10 = true := by decide +kernel
theorem actual1133at80 : fitRange 11 3 3 c1133 80 10 = true := by decide +kernel
theorem actual1133at90 : fitRange 11 3 3 c1133 90 10 = true := by decide +kernel
theorem actual1133at100 : fitRange 11 3 3 c1133 100 10 = true := by decide +kernel
theorem actual1133at110 : fitRange 11 3 3 c1133 110 10 = true := by decide +kernel
theorem actual1133at120 : fitRange 11 3 3 c1133 120 10 = true := by decide +kernel
theorem actual1133at130 : fitRange 11 3 3 c1133 130 10 = true := by decide +kernel
theorem actual1133at140 : fitRange 11 3 3 c1133 140 10 = true := by decide +kernel
theorem actual1133at150 : fitRange 11 3 3 c1133 150 10 = true := by decide +kernel
theorem actual1133at160 : fitRange 11 3 3 c1133 160 10 = true := by decide +kernel
theorem actual1133at170 : fitRange 11 3 3 c1133 170 10 = true := by decide +kernel
theorem actual1133at180 : fitRange 11 3 3 c1133 180 10 = true := by decide +kernel
theorem actual1133at190 : fitRange 11 3 3 c1133 190 10 = true := by decide +kernel
theorem actual1133at200 : fitRange 11 3 3 c1133 200 10 = true := by decide +kernel
theorem actual1133at210 : fitRange 11 3 3 c1133 210 10 = true := by decide +kernel
theorem actual1133at220 : fitRange 11 3 3 c1133 220 10 = true := by decide +kernel
theorem actual1133at230 : fitRange 11 3 3 c1133 230 10 = true := by decide +kernel
theorem actual1133at240 : fitRange 11 3 3 c1133 240 10 = true := by decide +kernel
theorem actual1133at250 : fitRange 11 3 3 c1133 250 10 = true := by decide +kernel
theorem actual1133at260 : fitRange 11 3 3 c1133 260 10 = true := by decide +kernel
theorem actual1133at270 : fitRange 11 3 3 c1133 270 10 = true := by decide +kernel
theorem actual1133at280 : fitRange 11 3 3 c1133 280 10 = true := by decide +kernel
theorem actual1133at290 : fitRange 11 3 3 c1133 290 10 = true := by decide +kernel
theorem actual1133at300 : fitRange 11 3 3 c1133 300 10 = true := by decide +kernel
theorem actual1133at310 : fitRange 11 3 3 c1133 310 10 = true := by decide +kernel

theorem fitted1133 : Fitted 11 3 3 c1133 := by
  have h : central 11 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at0 actual1133at10) (fit_append (x:=10) (y:=10) actual1133at20 actual1133at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at40 actual1133at50) (fit_append (x:=10) (y:=10) actual1133at60 actual1133at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at80 actual1133at90) (fit_append (x:=10) (y:=10) actual1133at100 actual1133at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at120 actual1133at130) (fit_append (x:=10) (y:=10) actual1133at140 actual1133at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at160 actual1133at170) (fit_append (x:=10) (y:=10) actual1133at180 actual1133at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at200 actual1133at210) (fit_append (x:=10) (y:=10) actual1133at220 actual1133at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at240 actual1133at250) (fit_append (x:=10) (y:=10) actual1133at260 actual1133at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1133at280 actual1133at290) (fit_append (x:=10) (y:=10) actual1133at300 actual1133at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1133
