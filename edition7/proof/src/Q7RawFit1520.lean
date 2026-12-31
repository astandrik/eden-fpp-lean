import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1520

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1520at0 : fitRange 15 2 0 c1520 0 10 = true := by decide +kernel
theorem actual1520at10 : fitRange 15 2 0 c1520 10 10 = true := by decide +kernel
theorem actual1520at20 : fitRange 15 2 0 c1520 20 10 = true := by decide +kernel
theorem actual1520at30 : fitRange 15 2 0 c1520 30 10 = true := by decide +kernel
theorem actual1520at40 : fitRange 15 2 0 c1520 40 10 = true := by decide +kernel
theorem actual1520at50 : fitRange 15 2 0 c1520 50 10 = true := by decide +kernel
theorem actual1520at60 : fitRange 15 2 0 c1520 60 10 = true := by decide +kernel
theorem actual1520at70 : fitRange 15 2 0 c1520 70 10 = true := by decide +kernel
theorem actual1520at80 : fitRange 15 2 0 c1520 80 10 = true := by decide +kernel
theorem actual1520at90 : fitRange 15 2 0 c1520 90 10 = true := by decide +kernel
theorem actual1520at100 : fitRange 15 2 0 c1520 100 10 = true := by decide +kernel
theorem actual1520at110 : fitRange 15 2 0 c1520 110 10 = true := by decide +kernel
theorem actual1520at120 : fitRange 15 2 0 c1520 120 10 = true := by decide +kernel
theorem actual1520at130 : fitRange 15 2 0 c1520 130 10 = true := by decide +kernel
theorem actual1520at140 : fitRange 15 2 0 c1520 140 10 = true := by decide +kernel
theorem actual1520at150 : fitRange 15 2 0 c1520 150 10 = true := by decide +kernel
theorem actual1520at160 : fitRange 15 2 0 c1520 160 10 = true := by decide +kernel
theorem actual1520at170 : fitRange 15 2 0 c1520 170 10 = true := by decide +kernel
theorem actual1520at180 : fitRange 15 2 0 c1520 180 10 = true := by decide +kernel
theorem actual1520at190 : fitRange 15 2 0 c1520 190 10 = true := by decide +kernel
theorem actual1520at200 : fitRange 15 2 0 c1520 200 10 = true := by decide +kernel
theorem actual1520at210 : fitRange 15 2 0 c1520 210 10 = true := by decide +kernel
theorem actual1520at220 : fitRange 15 2 0 c1520 220 10 = true := by decide +kernel
theorem actual1520at230 : fitRange 15 2 0 c1520 230 10 = true := by decide +kernel
theorem actual1520at240 : fitRange 15 2 0 c1520 240 10 = true := by decide +kernel
theorem actual1520at250 : fitRange 15 2 0 c1520 250 10 = true := by decide +kernel
theorem actual1520at260 : fitRange 15 2 0 c1520 260 10 = true := by decide +kernel
theorem actual1520at270 : fitRange 15 2 0 c1520 270 10 = true := by decide +kernel
theorem actual1520at280 : fitRange 15 2 0 c1520 280 10 = true := by decide +kernel
theorem actual1520at290 : fitRange 15 2 0 c1520 290 10 = true := by decide +kernel
theorem actual1520at300 : fitRange 15 2 0 c1520 300 10 = true := by decide +kernel
theorem actual1520at310 : fitRange 15 2 0 c1520 310 10 = true := by decide +kernel
theorem actual1520at320 : fitRange 15 2 0 c1520 320 10 = true := by decide +kernel
theorem actual1520at330 : fitRange 15 2 0 c1520 330 6 = true := by decide +kernel

theorem fitted1520 : Fitted 15 2 0 c1520 := by
  have h : central 15 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1520at0 actual1520at10) (fit_append (x:=10) (y:=10) actual1520at20 actual1520at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1520at40 actual1520at50) (fit_append (x:=10) (y:=10) actual1520at60 actual1520at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1520at80 actual1520at90) (fit_append (x:=10) (y:=10) actual1520at100 actual1520at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1520at120 actual1520at130) (fit_append (x:=10) (y:=20) actual1520at140 (fit_append (x:=10) (y:=10) actual1520at150 actual1520at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1520at170 actual1520at180) (fit_append (x:=10) (y:=10) actual1520at190 actual1520at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1520at210 actual1520at220) (fit_append (x:=10) (y:=10) actual1520at230 actual1520at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1520at250 actual1520at260) (fit_append (x:=10) (y:=10) actual1520at270 actual1520at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1520at290 actual1520at300) (fit_append (x:=10) (y:=16) actual1520at310 (fit_append (x:=10) (y:=6) actual1520at320 actual1520at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1520
