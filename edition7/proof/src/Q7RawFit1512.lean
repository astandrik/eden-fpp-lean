import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1512

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1512at0 : fitRange 15 1 2 c1512 0 10 = true := by decide +kernel
theorem actual1512at10 : fitRange 15 1 2 c1512 10 10 = true := by decide +kernel
theorem actual1512at20 : fitRange 15 1 2 c1512 20 10 = true := by decide +kernel
theorem actual1512at30 : fitRange 15 1 2 c1512 30 10 = true := by decide +kernel
theorem actual1512at40 : fitRange 15 1 2 c1512 40 10 = true := by decide +kernel
theorem actual1512at50 : fitRange 15 1 2 c1512 50 10 = true := by decide +kernel
theorem actual1512at60 : fitRange 15 1 2 c1512 60 10 = true := by decide +kernel
theorem actual1512at70 : fitRange 15 1 2 c1512 70 10 = true := by decide +kernel
theorem actual1512at80 : fitRange 15 1 2 c1512 80 10 = true := by decide +kernel
theorem actual1512at90 : fitRange 15 1 2 c1512 90 10 = true := by decide +kernel
theorem actual1512at100 : fitRange 15 1 2 c1512 100 10 = true := by decide +kernel
theorem actual1512at110 : fitRange 15 1 2 c1512 110 10 = true := by decide +kernel
theorem actual1512at120 : fitRange 15 1 2 c1512 120 10 = true := by decide +kernel
theorem actual1512at130 : fitRange 15 1 2 c1512 130 10 = true := by decide +kernel
theorem actual1512at140 : fitRange 15 1 2 c1512 140 10 = true := by decide +kernel
theorem actual1512at150 : fitRange 15 1 2 c1512 150 10 = true := by decide +kernel
theorem actual1512at160 : fitRange 15 1 2 c1512 160 10 = true := by decide +kernel
theorem actual1512at170 : fitRange 15 1 2 c1512 170 10 = true := by decide +kernel
theorem actual1512at180 : fitRange 15 1 2 c1512 180 10 = true := by decide +kernel
theorem actual1512at190 : fitRange 15 1 2 c1512 190 10 = true := by decide +kernel
theorem actual1512at200 : fitRange 15 1 2 c1512 200 10 = true := by decide +kernel
theorem actual1512at210 : fitRange 15 1 2 c1512 210 10 = true := by decide +kernel
theorem actual1512at220 : fitRange 15 1 2 c1512 220 10 = true := by decide +kernel
theorem actual1512at230 : fitRange 15 1 2 c1512 230 10 = true := by decide +kernel
theorem actual1512at240 : fitRange 15 1 2 c1512 240 10 = true := by decide +kernel
theorem actual1512at250 : fitRange 15 1 2 c1512 250 10 = true := by decide +kernel
theorem actual1512at260 : fitRange 15 1 2 c1512 260 10 = true := by decide +kernel
theorem actual1512at270 : fitRange 15 1 2 c1512 270 10 = true := by decide +kernel
theorem actual1512at280 : fitRange 15 1 2 c1512 280 10 = true := by decide +kernel
theorem actual1512at290 : fitRange 15 1 2 c1512 290 10 = true := by decide +kernel
theorem actual1512at300 : fitRange 15 1 2 c1512 300 10 = true := by decide +kernel
theorem actual1512at310 : fitRange 15 1 2 c1512 310 10 = true := by decide +kernel
theorem actual1512at320 : fitRange 15 1 2 c1512 320 10 = true := by decide +kernel
theorem actual1512at330 : fitRange 15 1 2 c1512 330 6 = true := by decide +kernel

theorem fitted1512 : Fitted 15 1 2 c1512 := by
  have h : central 15 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1512at0 actual1512at10) (fit_append (x:=10) (y:=10) actual1512at20 actual1512at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1512at40 actual1512at50) (fit_append (x:=10) (y:=10) actual1512at60 actual1512at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1512at80 actual1512at90) (fit_append (x:=10) (y:=10) actual1512at100 actual1512at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1512at120 actual1512at130) (fit_append (x:=10) (y:=20) actual1512at140 (fit_append (x:=10) (y:=10) actual1512at150 actual1512at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1512at170 actual1512at180) (fit_append (x:=10) (y:=10) actual1512at190 actual1512at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1512at210 actual1512at220) (fit_append (x:=10) (y:=10) actual1512at230 actual1512at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1512at250 actual1512at260) (fit_append (x:=10) (y:=10) actual1512at270 actual1512at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1512at290 actual1512at300) (fit_append (x:=10) (y:=16) actual1512at310 (fit_append (x:=10) (y:=6) actual1512at320 actual1512at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1512
