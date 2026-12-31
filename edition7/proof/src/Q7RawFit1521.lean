import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1521

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1521at0 : fitRange 15 2 1 c1521 0 10 = true := by decide +kernel
theorem actual1521at10 : fitRange 15 2 1 c1521 10 10 = true := by decide +kernel
theorem actual1521at20 : fitRange 15 2 1 c1521 20 10 = true := by decide +kernel
theorem actual1521at30 : fitRange 15 2 1 c1521 30 10 = true := by decide +kernel
theorem actual1521at40 : fitRange 15 2 1 c1521 40 10 = true := by decide +kernel
theorem actual1521at50 : fitRange 15 2 1 c1521 50 10 = true := by decide +kernel
theorem actual1521at60 : fitRange 15 2 1 c1521 60 10 = true := by decide +kernel
theorem actual1521at70 : fitRange 15 2 1 c1521 70 10 = true := by decide +kernel
theorem actual1521at80 : fitRange 15 2 1 c1521 80 10 = true := by decide +kernel
theorem actual1521at90 : fitRange 15 2 1 c1521 90 10 = true := by decide +kernel
theorem actual1521at100 : fitRange 15 2 1 c1521 100 10 = true := by decide +kernel
theorem actual1521at110 : fitRange 15 2 1 c1521 110 10 = true := by decide +kernel
theorem actual1521at120 : fitRange 15 2 1 c1521 120 10 = true := by decide +kernel
theorem actual1521at130 : fitRange 15 2 1 c1521 130 10 = true := by decide +kernel
theorem actual1521at140 : fitRange 15 2 1 c1521 140 10 = true := by decide +kernel
theorem actual1521at150 : fitRange 15 2 1 c1521 150 10 = true := by decide +kernel
theorem actual1521at160 : fitRange 15 2 1 c1521 160 10 = true := by decide +kernel
theorem actual1521at170 : fitRange 15 2 1 c1521 170 10 = true := by decide +kernel
theorem actual1521at180 : fitRange 15 2 1 c1521 180 10 = true := by decide +kernel
theorem actual1521at190 : fitRange 15 2 1 c1521 190 10 = true := by decide +kernel
theorem actual1521at200 : fitRange 15 2 1 c1521 200 10 = true := by decide +kernel
theorem actual1521at210 : fitRange 15 2 1 c1521 210 10 = true := by decide +kernel
theorem actual1521at220 : fitRange 15 2 1 c1521 220 10 = true := by decide +kernel
theorem actual1521at230 : fitRange 15 2 1 c1521 230 10 = true := by decide +kernel
theorem actual1521at240 : fitRange 15 2 1 c1521 240 10 = true := by decide +kernel
theorem actual1521at250 : fitRange 15 2 1 c1521 250 10 = true := by decide +kernel
theorem actual1521at260 : fitRange 15 2 1 c1521 260 10 = true := by decide +kernel
theorem actual1521at270 : fitRange 15 2 1 c1521 270 10 = true := by decide +kernel
theorem actual1521at280 : fitRange 15 2 1 c1521 280 10 = true := by decide +kernel
theorem actual1521at290 : fitRange 15 2 1 c1521 290 10 = true := by decide +kernel
theorem actual1521at300 : fitRange 15 2 1 c1521 300 10 = true := by decide +kernel
theorem actual1521at310 : fitRange 15 2 1 c1521 310 10 = true := by decide +kernel
theorem actual1521at320 : fitRange 15 2 1 c1521 320 10 = true := by decide +kernel
theorem actual1521at330 : fitRange 15 2 1 c1521 330 6 = true := by decide +kernel

theorem fitted1521 : Fitted 15 2 1 c1521 := by
  have h : central 15 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1521at0 actual1521at10) (fit_append (x:=10) (y:=10) actual1521at20 actual1521at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1521at40 actual1521at50) (fit_append (x:=10) (y:=10) actual1521at60 actual1521at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1521at80 actual1521at90) (fit_append (x:=10) (y:=10) actual1521at100 actual1521at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1521at120 actual1521at130) (fit_append (x:=10) (y:=20) actual1521at140 (fit_append (x:=10) (y:=10) actual1521at150 actual1521at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1521at170 actual1521at180) (fit_append (x:=10) (y:=10) actual1521at190 actual1521at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1521at210 actual1521at220) (fit_append (x:=10) (y:=10) actual1521at230 actual1521at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1521at250 actual1521at260) (fit_append (x:=10) (y:=10) actual1521at270 actual1521at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1521at290 actual1521at300) (fit_append (x:=10) (y:=16) actual1521at310 (fit_append (x:=10) (y:=6) actual1521at320 actual1521at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1521
