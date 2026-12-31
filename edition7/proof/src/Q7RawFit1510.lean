import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1510

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1510at0 : fitRange 15 1 0 c1510 0 10 = true := by decide +kernel
theorem actual1510at10 : fitRange 15 1 0 c1510 10 10 = true := by decide +kernel
theorem actual1510at20 : fitRange 15 1 0 c1510 20 10 = true := by decide +kernel
theorem actual1510at30 : fitRange 15 1 0 c1510 30 10 = true := by decide +kernel
theorem actual1510at40 : fitRange 15 1 0 c1510 40 10 = true := by decide +kernel
theorem actual1510at50 : fitRange 15 1 0 c1510 50 10 = true := by decide +kernel
theorem actual1510at60 : fitRange 15 1 0 c1510 60 10 = true := by decide +kernel
theorem actual1510at70 : fitRange 15 1 0 c1510 70 10 = true := by decide +kernel
theorem actual1510at80 : fitRange 15 1 0 c1510 80 10 = true := by decide +kernel
theorem actual1510at90 : fitRange 15 1 0 c1510 90 10 = true := by decide +kernel
theorem actual1510at100 : fitRange 15 1 0 c1510 100 10 = true := by decide +kernel
theorem actual1510at110 : fitRange 15 1 0 c1510 110 10 = true := by decide +kernel
theorem actual1510at120 : fitRange 15 1 0 c1510 120 10 = true := by decide +kernel
theorem actual1510at130 : fitRange 15 1 0 c1510 130 10 = true := by decide +kernel
theorem actual1510at140 : fitRange 15 1 0 c1510 140 10 = true := by decide +kernel
theorem actual1510at150 : fitRange 15 1 0 c1510 150 10 = true := by decide +kernel
theorem actual1510at160 : fitRange 15 1 0 c1510 160 10 = true := by decide +kernel
theorem actual1510at170 : fitRange 15 1 0 c1510 170 10 = true := by decide +kernel
theorem actual1510at180 : fitRange 15 1 0 c1510 180 10 = true := by decide +kernel
theorem actual1510at190 : fitRange 15 1 0 c1510 190 10 = true := by decide +kernel
theorem actual1510at200 : fitRange 15 1 0 c1510 200 10 = true := by decide +kernel
theorem actual1510at210 : fitRange 15 1 0 c1510 210 10 = true := by decide +kernel
theorem actual1510at220 : fitRange 15 1 0 c1510 220 10 = true := by decide +kernel
theorem actual1510at230 : fitRange 15 1 0 c1510 230 10 = true := by decide +kernel
theorem actual1510at240 : fitRange 15 1 0 c1510 240 10 = true := by decide +kernel
theorem actual1510at250 : fitRange 15 1 0 c1510 250 10 = true := by decide +kernel
theorem actual1510at260 : fitRange 15 1 0 c1510 260 10 = true := by decide +kernel
theorem actual1510at270 : fitRange 15 1 0 c1510 270 10 = true := by decide +kernel
theorem actual1510at280 : fitRange 15 1 0 c1510 280 10 = true := by decide +kernel
theorem actual1510at290 : fitRange 15 1 0 c1510 290 10 = true := by decide +kernel
theorem actual1510at300 : fitRange 15 1 0 c1510 300 10 = true := by decide +kernel
theorem actual1510at310 : fitRange 15 1 0 c1510 310 10 = true := by decide +kernel
theorem actual1510at320 : fitRange 15 1 0 c1510 320 10 = true := by decide +kernel
theorem actual1510at330 : fitRange 15 1 0 c1510 330 6 = true := by decide +kernel

theorem fitted1510 : Fitted 15 1 0 c1510 := by
  have h : central 15 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1510at0 actual1510at10) (fit_append (x:=10) (y:=10) actual1510at20 actual1510at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1510at40 actual1510at50) (fit_append (x:=10) (y:=10) actual1510at60 actual1510at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1510at80 actual1510at90) (fit_append (x:=10) (y:=10) actual1510at100 actual1510at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1510at120 actual1510at130) (fit_append (x:=10) (y:=20) actual1510at140 (fit_append (x:=10) (y:=10) actual1510at150 actual1510at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1510at170 actual1510at180) (fit_append (x:=10) (y:=10) actual1510at190 actual1510at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1510at210 actual1510at220) (fit_append (x:=10) (y:=10) actual1510at230 actual1510at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1510at250 actual1510at260) (fit_append (x:=10) (y:=10) actual1510at270 actual1510at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1510at290 actual1510at300) (fit_append (x:=10) (y:=16) actual1510at310 (fit_append (x:=10) (y:=6) actual1510at320 actual1510at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1510
