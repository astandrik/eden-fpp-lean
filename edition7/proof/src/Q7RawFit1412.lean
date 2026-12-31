import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1412

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1412at0 : fitRange 14 1 2 c1412 0 10 = true := by decide +kernel
theorem actual1412at10 : fitRange 14 1 2 c1412 10 10 = true := by decide +kernel
theorem actual1412at20 : fitRange 14 1 2 c1412 20 10 = true := by decide +kernel
theorem actual1412at30 : fitRange 14 1 2 c1412 30 10 = true := by decide +kernel
theorem actual1412at40 : fitRange 14 1 2 c1412 40 10 = true := by decide +kernel
theorem actual1412at50 : fitRange 14 1 2 c1412 50 10 = true := by decide +kernel
theorem actual1412at60 : fitRange 14 1 2 c1412 60 10 = true := by decide +kernel
theorem actual1412at70 : fitRange 14 1 2 c1412 70 10 = true := by decide +kernel
theorem actual1412at80 : fitRange 14 1 2 c1412 80 10 = true := by decide +kernel
theorem actual1412at90 : fitRange 14 1 2 c1412 90 10 = true := by decide +kernel
theorem actual1412at100 : fitRange 14 1 2 c1412 100 10 = true := by decide +kernel
theorem actual1412at110 : fitRange 14 1 2 c1412 110 10 = true := by decide +kernel
theorem actual1412at120 : fitRange 14 1 2 c1412 120 10 = true := by decide +kernel
theorem actual1412at130 : fitRange 14 1 2 c1412 130 10 = true := by decide +kernel
theorem actual1412at140 : fitRange 14 1 2 c1412 140 10 = true := by decide +kernel
theorem actual1412at150 : fitRange 14 1 2 c1412 150 10 = true := by decide +kernel
theorem actual1412at160 : fitRange 14 1 2 c1412 160 10 = true := by decide +kernel
theorem actual1412at170 : fitRange 14 1 2 c1412 170 10 = true := by decide +kernel
theorem actual1412at180 : fitRange 14 1 2 c1412 180 10 = true := by decide +kernel
theorem actual1412at190 : fitRange 14 1 2 c1412 190 10 = true := by decide +kernel
theorem actual1412at200 : fitRange 14 1 2 c1412 200 10 = true := by decide +kernel
theorem actual1412at210 : fitRange 14 1 2 c1412 210 10 = true := by decide +kernel
theorem actual1412at220 : fitRange 14 1 2 c1412 220 10 = true := by decide +kernel
theorem actual1412at230 : fitRange 14 1 2 c1412 230 10 = true := by decide +kernel
theorem actual1412at240 : fitRange 14 1 2 c1412 240 10 = true := by decide +kernel
theorem actual1412at250 : fitRange 14 1 2 c1412 250 10 = true := by decide +kernel
theorem actual1412at260 : fitRange 14 1 2 c1412 260 10 = true := by decide +kernel
theorem actual1412at270 : fitRange 14 1 2 c1412 270 10 = true := by decide +kernel
theorem actual1412at280 : fitRange 14 1 2 c1412 280 10 = true := by decide +kernel
theorem actual1412at290 : fitRange 14 1 2 c1412 290 10 = true := by decide +kernel
theorem actual1412at300 : fitRange 14 1 2 c1412 300 10 = true := by decide +kernel
theorem actual1412at310 : fitRange 14 1 2 c1412 310 10 = true := by decide +kernel
theorem actual1412at320 : fitRange 14 1 2 c1412 320 10 = true := by decide +kernel
theorem actual1412at330 : fitRange 14 1 2 c1412 330 2 = true := by decide +kernel

theorem fitted1412 : Fitted 14 1 2 c1412 := by
  have h : central 14 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1412at0 actual1412at10) (fit_append (x:=10) (y:=10) actual1412at20 actual1412at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1412at40 actual1412at50) (fit_append (x:=10) (y:=10) actual1412at60 actual1412at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1412at80 actual1412at90) (fit_append (x:=10) (y:=10) actual1412at100 actual1412at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1412at120 actual1412at130) (fit_append (x:=10) (y:=20) actual1412at140 (fit_append (x:=10) (y:=10) actual1412at150 actual1412at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1412at170 actual1412at180) (fit_append (x:=10) (y:=10) actual1412at190 actual1412at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1412at210 actual1412at220) (fit_append (x:=10) (y:=10) actual1412at230 actual1412at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1412at250 actual1412at260) (fit_append (x:=10) (y:=10) actual1412at270 actual1412at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1412at290 actual1412at300) (fit_append (x:=10) (y:=12) actual1412at310 (fit_append (x:=10) (y:=2) actual1412at320 actual1412at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1412
