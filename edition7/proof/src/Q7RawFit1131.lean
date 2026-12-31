import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1131

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1131at0 : fitRange 11 3 1 c1131 0 10 = true := by decide +kernel
theorem actual1131at10 : fitRange 11 3 1 c1131 10 10 = true := by decide +kernel
theorem actual1131at20 : fitRange 11 3 1 c1131 20 10 = true := by decide +kernel
theorem actual1131at30 : fitRange 11 3 1 c1131 30 10 = true := by decide +kernel
theorem actual1131at40 : fitRange 11 3 1 c1131 40 10 = true := by decide +kernel
theorem actual1131at50 : fitRange 11 3 1 c1131 50 10 = true := by decide +kernel
theorem actual1131at60 : fitRange 11 3 1 c1131 60 10 = true := by decide +kernel
theorem actual1131at70 : fitRange 11 3 1 c1131 70 10 = true := by decide +kernel
theorem actual1131at80 : fitRange 11 3 1 c1131 80 10 = true := by decide +kernel
theorem actual1131at90 : fitRange 11 3 1 c1131 90 10 = true := by decide +kernel
theorem actual1131at100 : fitRange 11 3 1 c1131 100 10 = true := by decide +kernel
theorem actual1131at110 : fitRange 11 3 1 c1131 110 10 = true := by decide +kernel
theorem actual1131at120 : fitRange 11 3 1 c1131 120 10 = true := by decide +kernel
theorem actual1131at130 : fitRange 11 3 1 c1131 130 10 = true := by decide +kernel
theorem actual1131at140 : fitRange 11 3 1 c1131 140 10 = true := by decide +kernel
theorem actual1131at150 : fitRange 11 3 1 c1131 150 10 = true := by decide +kernel
theorem actual1131at160 : fitRange 11 3 1 c1131 160 10 = true := by decide +kernel
theorem actual1131at170 : fitRange 11 3 1 c1131 170 10 = true := by decide +kernel
theorem actual1131at180 : fitRange 11 3 1 c1131 180 10 = true := by decide +kernel
theorem actual1131at190 : fitRange 11 3 1 c1131 190 10 = true := by decide +kernel
theorem actual1131at200 : fitRange 11 3 1 c1131 200 10 = true := by decide +kernel
theorem actual1131at210 : fitRange 11 3 1 c1131 210 10 = true := by decide +kernel
theorem actual1131at220 : fitRange 11 3 1 c1131 220 10 = true := by decide +kernel
theorem actual1131at230 : fitRange 11 3 1 c1131 230 10 = true := by decide +kernel
theorem actual1131at240 : fitRange 11 3 1 c1131 240 10 = true := by decide +kernel
theorem actual1131at250 : fitRange 11 3 1 c1131 250 10 = true := by decide +kernel
theorem actual1131at260 : fitRange 11 3 1 c1131 260 10 = true := by decide +kernel
theorem actual1131at270 : fitRange 11 3 1 c1131 270 10 = true := by decide +kernel
theorem actual1131at280 : fitRange 11 3 1 c1131 280 10 = true := by decide +kernel
theorem actual1131at290 : fitRange 11 3 1 c1131 290 10 = true := by decide +kernel
theorem actual1131at300 : fitRange 11 3 1 c1131 300 10 = true := by decide +kernel
theorem actual1131at310 : fitRange 11 3 1 c1131 310 10 = true := by decide +kernel

theorem fitted1131 : Fitted 11 3 1 c1131 := by
  have h : central 11 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at0 actual1131at10) (fit_append (x:=10) (y:=10) actual1131at20 actual1131at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at40 actual1131at50) (fit_append (x:=10) (y:=10) actual1131at60 actual1131at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at80 actual1131at90) (fit_append (x:=10) (y:=10) actual1131at100 actual1131at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at120 actual1131at130) (fit_append (x:=10) (y:=10) actual1131at140 actual1131at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at160 actual1131at170) (fit_append (x:=10) (y:=10) actual1131at180 actual1131at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at200 actual1131at210) (fit_append (x:=10) (y:=10) actual1131at220 actual1131at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at240 actual1131at250) (fit_append (x:=10) (y:=10) actual1131at260 actual1131at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1131at280 actual1131at290) (fit_append (x:=10) (y:=10) actual1131at300 actual1131at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1131
