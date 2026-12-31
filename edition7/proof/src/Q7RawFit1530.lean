import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1530

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1530at0 : fitRange 15 3 0 c1530 0 10 = true := by decide +kernel
theorem actual1530at10 : fitRange 15 3 0 c1530 10 10 = true := by decide +kernel
theorem actual1530at20 : fitRange 15 3 0 c1530 20 10 = true := by decide +kernel
theorem actual1530at30 : fitRange 15 3 0 c1530 30 10 = true := by decide +kernel
theorem actual1530at40 : fitRange 15 3 0 c1530 40 10 = true := by decide +kernel
theorem actual1530at50 : fitRange 15 3 0 c1530 50 10 = true := by decide +kernel
theorem actual1530at60 : fitRange 15 3 0 c1530 60 10 = true := by decide +kernel
theorem actual1530at70 : fitRange 15 3 0 c1530 70 10 = true := by decide +kernel
theorem actual1530at80 : fitRange 15 3 0 c1530 80 10 = true := by decide +kernel
theorem actual1530at90 : fitRange 15 3 0 c1530 90 10 = true := by decide +kernel
theorem actual1530at100 : fitRange 15 3 0 c1530 100 10 = true := by decide +kernel
theorem actual1530at110 : fitRange 15 3 0 c1530 110 10 = true := by decide +kernel
theorem actual1530at120 : fitRange 15 3 0 c1530 120 10 = true := by decide +kernel
theorem actual1530at130 : fitRange 15 3 0 c1530 130 10 = true := by decide +kernel
theorem actual1530at140 : fitRange 15 3 0 c1530 140 10 = true := by decide +kernel
theorem actual1530at150 : fitRange 15 3 0 c1530 150 10 = true := by decide +kernel
theorem actual1530at160 : fitRange 15 3 0 c1530 160 10 = true := by decide +kernel
theorem actual1530at170 : fitRange 15 3 0 c1530 170 10 = true := by decide +kernel
theorem actual1530at180 : fitRange 15 3 0 c1530 180 10 = true := by decide +kernel
theorem actual1530at190 : fitRange 15 3 0 c1530 190 10 = true := by decide +kernel
theorem actual1530at200 : fitRange 15 3 0 c1530 200 10 = true := by decide +kernel
theorem actual1530at210 : fitRange 15 3 0 c1530 210 10 = true := by decide +kernel
theorem actual1530at220 : fitRange 15 3 0 c1530 220 10 = true := by decide +kernel
theorem actual1530at230 : fitRange 15 3 0 c1530 230 10 = true := by decide +kernel
theorem actual1530at240 : fitRange 15 3 0 c1530 240 10 = true := by decide +kernel
theorem actual1530at250 : fitRange 15 3 0 c1530 250 10 = true := by decide +kernel
theorem actual1530at260 : fitRange 15 3 0 c1530 260 10 = true := by decide +kernel
theorem actual1530at270 : fitRange 15 3 0 c1530 270 10 = true := by decide +kernel
theorem actual1530at280 : fitRange 15 3 0 c1530 280 10 = true := by decide +kernel
theorem actual1530at290 : fitRange 15 3 0 c1530 290 10 = true := by decide +kernel
theorem actual1530at300 : fitRange 15 3 0 c1530 300 10 = true := by decide +kernel
theorem actual1530at310 : fitRange 15 3 0 c1530 310 10 = true := by decide +kernel
theorem actual1530at320 : fitRange 15 3 0 c1530 320 10 = true := by decide +kernel
theorem actual1530at330 : fitRange 15 3 0 c1530 330 6 = true := by decide +kernel

theorem fitted1530 : Fitted 15 3 0 c1530 := by
  have h : central 15 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1530at0 actual1530at10) (fit_append (x:=10) (y:=10) actual1530at20 actual1530at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1530at40 actual1530at50) (fit_append (x:=10) (y:=10) actual1530at60 actual1530at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1530at80 actual1530at90) (fit_append (x:=10) (y:=10) actual1530at100 actual1530at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1530at120 actual1530at130) (fit_append (x:=10) (y:=20) actual1530at140 (fit_append (x:=10) (y:=10) actual1530at150 actual1530at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1530at170 actual1530at180) (fit_append (x:=10) (y:=10) actual1530at190 actual1530at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1530at210 actual1530at220) (fit_append (x:=10) (y:=10) actual1530at230 actual1530at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1530at250 actual1530at260) (fit_append (x:=10) (y:=10) actual1530at270 actual1530at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1530at290 actual1530at300) (fit_append (x:=10) (y:=16) actual1530at310 (fit_append (x:=10) (y:=6) actual1530at320 actual1530at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1530
