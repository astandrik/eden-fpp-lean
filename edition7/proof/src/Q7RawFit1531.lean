import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1531

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1531at0 : fitRange 15 3 1 c1531 0 10 = true := by decide +kernel
theorem actual1531at10 : fitRange 15 3 1 c1531 10 10 = true := by decide +kernel
theorem actual1531at20 : fitRange 15 3 1 c1531 20 10 = true := by decide +kernel
theorem actual1531at30 : fitRange 15 3 1 c1531 30 10 = true := by decide +kernel
theorem actual1531at40 : fitRange 15 3 1 c1531 40 10 = true := by decide +kernel
theorem actual1531at50 : fitRange 15 3 1 c1531 50 10 = true := by decide +kernel
theorem actual1531at60 : fitRange 15 3 1 c1531 60 10 = true := by decide +kernel
theorem actual1531at70 : fitRange 15 3 1 c1531 70 10 = true := by decide +kernel
theorem actual1531at80 : fitRange 15 3 1 c1531 80 10 = true := by decide +kernel
theorem actual1531at90 : fitRange 15 3 1 c1531 90 10 = true := by decide +kernel
theorem actual1531at100 : fitRange 15 3 1 c1531 100 10 = true := by decide +kernel
theorem actual1531at110 : fitRange 15 3 1 c1531 110 10 = true := by decide +kernel
theorem actual1531at120 : fitRange 15 3 1 c1531 120 10 = true := by decide +kernel
theorem actual1531at130 : fitRange 15 3 1 c1531 130 10 = true := by decide +kernel
theorem actual1531at140 : fitRange 15 3 1 c1531 140 10 = true := by decide +kernel
theorem actual1531at150 : fitRange 15 3 1 c1531 150 10 = true := by decide +kernel
theorem actual1531at160 : fitRange 15 3 1 c1531 160 10 = true := by decide +kernel
theorem actual1531at170 : fitRange 15 3 1 c1531 170 10 = true := by decide +kernel
theorem actual1531at180 : fitRange 15 3 1 c1531 180 10 = true := by decide +kernel
theorem actual1531at190 : fitRange 15 3 1 c1531 190 10 = true := by decide +kernel
theorem actual1531at200 : fitRange 15 3 1 c1531 200 10 = true := by decide +kernel
theorem actual1531at210 : fitRange 15 3 1 c1531 210 10 = true := by decide +kernel
theorem actual1531at220 : fitRange 15 3 1 c1531 220 10 = true := by decide +kernel
theorem actual1531at230 : fitRange 15 3 1 c1531 230 10 = true := by decide +kernel
theorem actual1531at240 : fitRange 15 3 1 c1531 240 10 = true := by decide +kernel
theorem actual1531at250 : fitRange 15 3 1 c1531 250 10 = true := by decide +kernel
theorem actual1531at260 : fitRange 15 3 1 c1531 260 10 = true := by decide +kernel
theorem actual1531at270 : fitRange 15 3 1 c1531 270 10 = true := by decide +kernel
theorem actual1531at280 : fitRange 15 3 1 c1531 280 10 = true := by decide +kernel
theorem actual1531at290 : fitRange 15 3 1 c1531 290 10 = true := by decide +kernel
theorem actual1531at300 : fitRange 15 3 1 c1531 300 10 = true := by decide +kernel
theorem actual1531at310 : fitRange 15 3 1 c1531 310 10 = true := by decide +kernel
theorem actual1531at320 : fitRange 15 3 1 c1531 320 10 = true := by decide +kernel
theorem actual1531at330 : fitRange 15 3 1 c1531 330 6 = true := by decide +kernel

theorem fitted1531 : Fitted 15 3 1 c1531 := by
  have h : central 15 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1531at0 actual1531at10) (fit_append (x:=10) (y:=10) actual1531at20 actual1531at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1531at40 actual1531at50) (fit_append (x:=10) (y:=10) actual1531at60 actual1531at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1531at80 actual1531at90) (fit_append (x:=10) (y:=10) actual1531at100 actual1531at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1531at120 actual1531at130) (fit_append (x:=10) (y:=20) actual1531at140 (fit_append (x:=10) (y:=10) actual1531at150 actual1531at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1531at170 actual1531at180) (fit_append (x:=10) (y:=10) actual1531at190 actual1531at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1531at210 actual1531at220) (fit_append (x:=10) (y:=10) actual1531at230 actual1531at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1531at250 actual1531at260) (fit_append (x:=10) (y:=10) actual1531at270 actual1531at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1531at290 actual1531at300) (fit_append (x:=10) (y:=16) actual1531at310 (fit_append (x:=10) (y:=6) actual1531at320 actual1531at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1531
