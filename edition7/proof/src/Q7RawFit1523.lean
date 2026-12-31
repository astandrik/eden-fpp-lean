import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1523

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1523at0 : fitRange 15 2 3 c1523 0 10 = true := by decide +kernel
theorem actual1523at10 : fitRange 15 2 3 c1523 10 10 = true := by decide +kernel
theorem actual1523at20 : fitRange 15 2 3 c1523 20 10 = true := by decide +kernel
theorem actual1523at30 : fitRange 15 2 3 c1523 30 10 = true := by decide +kernel
theorem actual1523at40 : fitRange 15 2 3 c1523 40 10 = true := by decide +kernel
theorem actual1523at50 : fitRange 15 2 3 c1523 50 10 = true := by decide +kernel
theorem actual1523at60 : fitRange 15 2 3 c1523 60 10 = true := by decide +kernel
theorem actual1523at70 : fitRange 15 2 3 c1523 70 10 = true := by decide +kernel
theorem actual1523at80 : fitRange 15 2 3 c1523 80 10 = true := by decide +kernel
theorem actual1523at90 : fitRange 15 2 3 c1523 90 10 = true := by decide +kernel
theorem actual1523at100 : fitRange 15 2 3 c1523 100 10 = true := by decide +kernel
theorem actual1523at110 : fitRange 15 2 3 c1523 110 10 = true := by decide +kernel
theorem actual1523at120 : fitRange 15 2 3 c1523 120 10 = true := by decide +kernel
theorem actual1523at130 : fitRange 15 2 3 c1523 130 10 = true := by decide +kernel
theorem actual1523at140 : fitRange 15 2 3 c1523 140 10 = true := by decide +kernel
theorem actual1523at150 : fitRange 15 2 3 c1523 150 10 = true := by decide +kernel
theorem actual1523at160 : fitRange 15 2 3 c1523 160 10 = true := by decide +kernel
theorem actual1523at170 : fitRange 15 2 3 c1523 170 10 = true := by decide +kernel
theorem actual1523at180 : fitRange 15 2 3 c1523 180 10 = true := by decide +kernel
theorem actual1523at190 : fitRange 15 2 3 c1523 190 10 = true := by decide +kernel
theorem actual1523at200 : fitRange 15 2 3 c1523 200 10 = true := by decide +kernel
theorem actual1523at210 : fitRange 15 2 3 c1523 210 10 = true := by decide +kernel
theorem actual1523at220 : fitRange 15 2 3 c1523 220 10 = true := by decide +kernel
theorem actual1523at230 : fitRange 15 2 3 c1523 230 10 = true := by decide +kernel
theorem actual1523at240 : fitRange 15 2 3 c1523 240 10 = true := by decide +kernel
theorem actual1523at250 : fitRange 15 2 3 c1523 250 10 = true := by decide +kernel
theorem actual1523at260 : fitRange 15 2 3 c1523 260 10 = true := by decide +kernel
theorem actual1523at270 : fitRange 15 2 3 c1523 270 10 = true := by decide +kernel
theorem actual1523at280 : fitRange 15 2 3 c1523 280 10 = true := by decide +kernel
theorem actual1523at290 : fitRange 15 2 3 c1523 290 10 = true := by decide +kernel
theorem actual1523at300 : fitRange 15 2 3 c1523 300 10 = true := by decide +kernel
theorem actual1523at310 : fitRange 15 2 3 c1523 310 10 = true := by decide +kernel
theorem actual1523at320 : fitRange 15 2 3 c1523 320 10 = true := by decide +kernel
theorem actual1523at330 : fitRange 15 2 3 c1523 330 6 = true := by decide +kernel

theorem fitted1523 : Fitted 15 2 3 c1523 := by
  have h : central 15 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1523at0 actual1523at10) (fit_append (x:=10) (y:=10) actual1523at20 actual1523at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1523at40 actual1523at50) (fit_append (x:=10) (y:=10) actual1523at60 actual1523at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1523at80 actual1523at90) (fit_append (x:=10) (y:=10) actual1523at100 actual1523at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1523at120 actual1523at130) (fit_append (x:=10) (y:=20) actual1523at140 (fit_append (x:=10) (y:=10) actual1523at150 actual1523at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1523at170 actual1523at180) (fit_append (x:=10) (y:=10) actual1523at190 actual1523at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1523at210 actual1523at220) (fit_append (x:=10) (y:=10) actual1523at230 actual1523at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1523at250 actual1523at260) (fit_append (x:=10) (y:=10) actual1523at270 actual1523at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1523at290 actual1523at300) (fit_append (x:=10) (y:=16) actual1523at310 (fit_append (x:=10) (y:=6) actual1523at320 actual1523at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1523
