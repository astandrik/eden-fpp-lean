import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1431

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1431at0 : fitRange 14 3 1 c1431 0 10 = true := by decide +kernel
theorem actual1431at10 : fitRange 14 3 1 c1431 10 10 = true := by decide +kernel
theorem actual1431at20 : fitRange 14 3 1 c1431 20 10 = true := by decide +kernel
theorem actual1431at30 : fitRange 14 3 1 c1431 30 10 = true := by decide +kernel
theorem actual1431at40 : fitRange 14 3 1 c1431 40 10 = true := by decide +kernel
theorem actual1431at50 : fitRange 14 3 1 c1431 50 10 = true := by decide +kernel
theorem actual1431at60 : fitRange 14 3 1 c1431 60 10 = true := by decide +kernel
theorem actual1431at70 : fitRange 14 3 1 c1431 70 10 = true := by decide +kernel
theorem actual1431at80 : fitRange 14 3 1 c1431 80 10 = true := by decide +kernel
theorem actual1431at90 : fitRange 14 3 1 c1431 90 10 = true := by decide +kernel
theorem actual1431at100 : fitRange 14 3 1 c1431 100 10 = true := by decide +kernel
theorem actual1431at110 : fitRange 14 3 1 c1431 110 10 = true := by decide +kernel
theorem actual1431at120 : fitRange 14 3 1 c1431 120 10 = true := by decide +kernel
theorem actual1431at130 : fitRange 14 3 1 c1431 130 10 = true := by decide +kernel
theorem actual1431at140 : fitRange 14 3 1 c1431 140 10 = true := by decide +kernel
theorem actual1431at150 : fitRange 14 3 1 c1431 150 10 = true := by decide +kernel
theorem actual1431at160 : fitRange 14 3 1 c1431 160 10 = true := by decide +kernel
theorem actual1431at170 : fitRange 14 3 1 c1431 170 10 = true := by decide +kernel
theorem actual1431at180 : fitRange 14 3 1 c1431 180 10 = true := by decide +kernel
theorem actual1431at190 : fitRange 14 3 1 c1431 190 10 = true := by decide +kernel
theorem actual1431at200 : fitRange 14 3 1 c1431 200 10 = true := by decide +kernel
theorem actual1431at210 : fitRange 14 3 1 c1431 210 10 = true := by decide +kernel
theorem actual1431at220 : fitRange 14 3 1 c1431 220 10 = true := by decide +kernel
theorem actual1431at230 : fitRange 14 3 1 c1431 230 10 = true := by decide +kernel
theorem actual1431at240 : fitRange 14 3 1 c1431 240 10 = true := by decide +kernel
theorem actual1431at250 : fitRange 14 3 1 c1431 250 10 = true := by decide +kernel
theorem actual1431at260 : fitRange 14 3 1 c1431 260 10 = true := by decide +kernel
theorem actual1431at270 : fitRange 14 3 1 c1431 270 10 = true := by decide +kernel
theorem actual1431at280 : fitRange 14 3 1 c1431 280 10 = true := by decide +kernel
theorem actual1431at290 : fitRange 14 3 1 c1431 290 10 = true := by decide +kernel
theorem actual1431at300 : fitRange 14 3 1 c1431 300 10 = true := by decide +kernel
theorem actual1431at310 : fitRange 14 3 1 c1431 310 10 = true := by decide +kernel
theorem actual1431at320 : fitRange 14 3 1 c1431 320 10 = true := by decide +kernel
theorem actual1431at330 : fitRange 14 3 1 c1431 330 2 = true := by decide +kernel

theorem fitted1431 : Fitted 14 3 1 c1431 := by
  have h : central 14 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1431at0 actual1431at10) (fit_append (x:=10) (y:=10) actual1431at20 actual1431at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1431at40 actual1431at50) (fit_append (x:=10) (y:=10) actual1431at60 actual1431at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1431at80 actual1431at90) (fit_append (x:=10) (y:=10) actual1431at100 actual1431at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1431at120 actual1431at130) (fit_append (x:=10) (y:=20) actual1431at140 (fit_append (x:=10) (y:=10) actual1431at150 actual1431at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1431at170 actual1431at180) (fit_append (x:=10) (y:=10) actual1431at190 actual1431at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1431at210 actual1431at220) (fit_append (x:=10) (y:=10) actual1431at230 actual1431at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1431at250 actual1431at260) (fit_append (x:=10) (y:=10) actual1431at270 actual1431at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1431at290 actual1431at300) (fit_append (x:=10) (y:=12) actual1431at310 (fit_append (x:=10) (y:=2) actual1431at320 actual1431at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1431
