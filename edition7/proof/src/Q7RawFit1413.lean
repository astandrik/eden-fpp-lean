import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1413

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1413at0 : fitRange 14 1 3 c1413 0 10 = true := by decide +kernel
theorem actual1413at10 : fitRange 14 1 3 c1413 10 10 = true := by decide +kernel
theorem actual1413at20 : fitRange 14 1 3 c1413 20 10 = true := by decide +kernel
theorem actual1413at30 : fitRange 14 1 3 c1413 30 10 = true := by decide +kernel
theorem actual1413at40 : fitRange 14 1 3 c1413 40 10 = true := by decide +kernel
theorem actual1413at50 : fitRange 14 1 3 c1413 50 10 = true := by decide +kernel
theorem actual1413at60 : fitRange 14 1 3 c1413 60 10 = true := by decide +kernel
theorem actual1413at70 : fitRange 14 1 3 c1413 70 10 = true := by decide +kernel
theorem actual1413at80 : fitRange 14 1 3 c1413 80 10 = true := by decide +kernel
theorem actual1413at90 : fitRange 14 1 3 c1413 90 10 = true := by decide +kernel
theorem actual1413at100 : fitRange 14 1 3 c1413 100 10 = true := by decide +kernel
theorem actual1413at110 : fitRange 14 1 3 c1413 110 10 = true := by decide +kernel
theorem actual1413at120 : fitRange 14 1 3 c1413 120 10 = true := by decide +kernel
theorem actual1413at130 : fitRange 14 1 3 c1413 130 10 = true := by decide +kernel
theorem actual1413at140 : fitRange 14 1 3 c1413 140 10 = true := by decide +kernel
theorem actual1413at150 : fitRange 14 1 3 c1413 150 10 = true := by decide +kernel
theorem actual1413at160 : fitRange 14 1 3 c1413 160 10 = true := by decide +kernel
theorem actual1413at170 : fitRange 14 1 3 c1413 170 10 = true := by decide +kernel
theorem actual1413at180 : fitRange 14 1 3 c1413 180 10 = true := by decide +kernel
theorem actual1413at190 : fitRange 14 1 3 c1413 190 10 = true := by decide +kernel
theorem actual1413at200 : fitRange 14 1 3 c1413 200 10 = true := by decide +kernel
theorem actual1413at210 : fitRange 14 1 3 c1413 210 10 = true := by decide +kernel
theorem actual1413at220 : fitRange 14 1 3 c1413 220 10 = true := by decide +kernel
theorem actual1413at230 : fitRange 14 1 3 c1413 230 10 = true := by decide +kernel
theorem actual1413at240 : fitRange 14 1 3 c1413 240 10 = true := by decide +kernel
theorem actual1413at250 : fitRange 14 1 3 c1413 250 10 = true := by decide +kernel
theorem actual1413at260 : fitRange 14 1 3 c1413 260 10 = true := by decide +kernel
theorem actual1413at270 : fitRange 14 1 3 c1413 270 10 = true := by decide +kernel
theorem actual1413at280 : fitRange 14 1 3 c1413 280 10 = true := by decide +kernel
theorem actual1413at290 : fitRange 14 1 3 c1413 290 10 = true := by decide +kernel
theorem actual1413at300 : fitRange 14 1 3 c1413 300 10 = true := by decide +kernel
theorem actual1413at310 : fitRange 14 1 3 c1413 310 10 = true := by decide +kernel
theorem actual1413at320 : fitRange 14 1 3 c1413 320 10 = true := by decide +kernel
theorem actual1413at330 : fitRange 14 1 3 c1413 330 2 = true := by decide +kernel

theorem fitted1413 : Fitted 14 1 3 c1413 := by
  have h : central 14 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1413at0 actual1413at10) (fit_append (x:=10) (y:=10) actual1413at20 actual1413at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1413at40 actual1413at50) (fit_append (x:=10) (y:=10) actual1413at60 actual1413at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1413at80 actual1413at90) (fit_append (x:=10) (y:=10) actual1413at100 actual1413at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1413at120 actual1413at130) (fit_append (x:=10) (y:=20) actual1413at140 (fit_append (x:=10) (y:=10) actual1413at150 actual1413at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1413at170 actual1413at180) (fit_append (x:=10) (y:=10) actual1413at190 actual1413at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1413at210 actual1413at220) (fit_append (x:=10) (y:=10) actual1413at230 actual1413at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1413at250 actual1413at260) (fit_append (x:=10) (y:=10) actual1413at270 actual1413at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1413at290 actual1413at300) (fit_append (x:=10) (y:=12) actual1413at310 (fit_append (x:=10) (y:=2) actual1413at320 actual1413at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1413
