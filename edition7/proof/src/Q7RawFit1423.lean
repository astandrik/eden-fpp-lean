import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1423

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1423at0 : fitRange 14 2 3 c1423 0 10 = true := by decide +kernel
theorem actual1423at10 : fitRange 14 2 3 c1423 10 10 = true := by decide +kernel
theorem actual1423at20 : fitRange 14 2 3 c1423 20 10 = true := by decide +kernel
theorem actual1423at30 : fitRange 14 2 3 c1423 30 10 = true := by decide +kernel
theorem actual1423at40 : fitRange 14 2 3 c1423 40 10 = true := by decide +kernel
theorem actual1423at50 : fitRange 14 2 3 c1423 50 10 = true := by decide +kernel
theorem actual1423at60 : fitRange 14 2 3 c1423 60 10 = true := by decide +kernel
theorem actual1423at70 : fitRange 14 2 3 c1423 70 10 = true := by decide +kernel
theorem actual1423at80 : fitRange 14 2 3 c1423 80 10 = true := by decide +kernel
theorem actual1423at90 : fitRange 14 2 3 c1423 90 10 = true := by decide +kernel
theorem actual1423at100 : fitRange 14 2 3 c1423 100 10 = true := by decide +kernel
theorem actual1423at110 : fitRange 14 2 3 c1423 110 10 = true := by decide +kernel
theorem actual1423at120 : fitRange 14 2 3 c1423 120 10 = true := by decide +kernel
theorem actual1423at130 : fitRange 14 2 3 c1423 130 10 = true := by decide +kernel
theorem actual1423at140 : fitRange 14 2 3 c1423 140 10 = true := by decide +kernel
theorem actual1423at150 : fitRange 14 2 3 c1423 150 10 = true := by decide +kernel
theorem actual1423at160 : fitRange 14 2 3 c1423 160 10 = true := by decide +kernel
theorem actual1423at170 : fitRange 14 2 3 c1423 170 10 = true := by decide +kernel
theorem actual1423at180 : fitRange 14 2 3 c1423 180 10 = true := by decide +kernel
theorem actual1423at190 : fitRange 14 2 3 c1423 190 10 = true := by decide +kernel
theorem actual1423at200 : fitRange 14 2 3 c1423 200 10 = true := by decide +kernel
theorem actual1423at210 : fitRange 14 2 3 c1423 210 10 = true := by decide +kernel
theorem actual1423at220 : fitRange 14 2 3 c1423 220 10 = true := by decide +kernel
theorem actual1423at230 : fitRange 14 2 3 c1423 230 10 = true := by decide +kernel
theorem actual1423at240 : fitRange 14 2 3 c1423 240 10 = true := by decide +kernel
theorem actual1423at250 : fitRange 14 2 3 c1423 250 10 = true := by decide +kernel
theorem actual1423at260 : fitRange 14 2 3 c1423 260 10 = true := by decide +kernel
theorem actual1423at270 : fitRange 14 2 3 c1423 270 10 = true := by decide +kernel
theorem actual1423at280 : fitRange 14 2 3 c1423 280 10 = true := by decide +kernel
theorem actual1423at290 : fitRange 14 2 3 c1423 290 10 = true := by decide +kernel
theorem actual1423at300 : fitRange 14 2 3 c1423 300 10 = true := by decide +kernel
theorem actual1423at310 : fitRange 14 2 3 c1423 310 10 = true := by decide +kernel
theorem actual1423at320 : fitRange 14 2 3 c1423 320 10 = true := by decide +kernel
theorem actual1423at330 : fitRange 14 2 3 c1423 330 2 = true := by decide +kernel

theorem fitted1423 : Fitted 14 2 3 c1423 := by
  have h : central 14 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1423at0 actual1423at10) (fit_append (x:=10) (y:=10) actual1423at20 actual1423at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1423at40 actual1423at50) (fit_append (x:=10) (y:=10) actual1423at60 actual1423at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1423at80 actual1423at90) (fit_append (x:=10) (y:=10) actual1423at100 actual1423at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1423at120 actual1423at130) (fit_append (x:=10) (y:=20) actual1423at140 (fit_append (x:=10) (y:=10) actual1423at150 actual1423at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1423at170 actual1423at180) (fit_append (x:=10) (y:=10) actual1423at190 actual1423at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1423at210 actual1423at220) (fit_append (x:=10) (y:=10) actual1423at230 actual1423at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1423at250 actual1423at260) (fit_append (x:=10) (y:=10) actual1423at270 actual1423at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1423at290 actual1423at300) (fit_append (x:=10) (y:=12) actual1423at310 (fit_append (x:=10) (y:=2) actual1423at320 actual1423at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1423
