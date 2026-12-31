import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1422

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1422at0 : fitRange 14 2 2 c1422 0 10 = true := by decide +kernel
theorem actual1422at10 : fitRange 14 2 2 c1422 10 10 = true := by decide +kernel
theorem actual1422at20 : fitRange 14 2 2 c1422 20 10 = true := by decide +kernel
theorem actual1422at30 : fitRange 14 2 2 c1422 30 10 = true := by decide +kernel
theorem actual1422at40 : fitRange 14 2 2 c1422 40 10 = true := by decide +kernel
theorem actual1422at50 : fitRange 14 2 2 c1422 50 10 = true := by decide +kernel
theorem actual1422at60 : fitRange 14 2 2 c1422 60 10 = true := by decide +kernel
theorem actual1422at70 : fitRange 14 2 2 c1422 70 10 = true := by decide +kernel
theorem actual1422at80 : fitRange 14 2 2 c1422 80 10 = true := by decide +kernel
theorem actual1422at90 : fitRange 14 2 2 c1422 90 10 = true := by decide +kernel
theorem actual1422at100 : fitRange 14 2 2 c1422 100 10 = true := by decide +kernel
theorem actual1422at110 : fitRange 14 2 2 c1422 110 10 = true := by decide +kernel
theorem actual1422at120 : fitRange 14 2 2 c1422 120 10 = true := by decide +kernel
theorem actual1422at130 : fitRange 14 2 2 c1422 130 10 = true := by decide +kernel
theorem actual1422at140 : fitRange 14 2 2 c1422 140 10 = true := by decide +kernel
theorem actual1422at150 : fitRange 14 2 2 c1422 150 10 = true := by decide +kernel
theorem actual1422at160 : fitRange 14 2 2 c1422 160 10 = true := by decide +kernel
theorem actual1422at170 : fitRange 14 2 2 c1422 170 10 = true := by decide +kernel
theorem actual1422at180 : fitRange 14 2 2 c1422 180 10 = true := by decide +kernel
theorem actual1422at190 : fitRange 14 2 2 c1422 190 10 = true := by decide +kernel
theorem actual1422at200 : fitRange 14 2 2 c1422 200 10 = true := by decide +kernel
theorem actual1422at210 : fitRange 14 2 2 c1422 210 10 = true := by decide +kernel
theorem actual1422at220 : fitRange 14 2 2 c1422 220 10 = true := by decide +kernel
theorem actual1422at230 : fitRange 14 2 2 c1422 230 10 = true := by decide +kernel
theorem actual1422at240 : fitRange 14 2 2 c1422 240 10 = true := by decide +kernel
theorem actual1422at250 : fitRange 14 2 2 c1422 250 10 = true := by decide +kernel
theorem actual1422at260 : fitRange 14 2 2 c1422 260 10 = true := by decide +kernel
theorem actual1422at270 : fitRange 14 2 2 c1422 270 10 = true := by decide +kernel
theorem actual1422at280 : fitRange 14 2 2 c1422 280 10 = true := by decide +kernel
theorem actual1422at290 : fitRange 14 2 2 c1422 290 10 = true := by decide +kernel
theorem actual1422at300 : fitRange 14 2 2 c1422 300 10 = true := by decide +kernel
theorem actual1422at310 : fitRange 14 2 2 c1422 310 10 = true := by decide +kernel
theorem actual1422at320 : fitRange 14 2 2 c1422 320 10 = true := by decide +kernel
theorem actual1422at330 : fitRange 14 2 2 c1422 330 2 = true := by decide +kernel

theorem fitted1422 : Fitted 14 2 2 c1422 := by
  have h : central 14 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1422at0 actual1422at10) (fit_append (x:=10) (y:=10) actual1422at20 actual1422at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1422at40 actual1422at50) (fit_append (x:=10) (y:=10) actual1422at60 actual1422at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1422at80 actual1422at90) (fit_append (x:=10) (y:=10) actual1422at100 actual1422at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1422at120 actual1422at130) (fit_append (x:=10) (y:=20) actual1422at140 (fit_append (x:=10) (y:=10) actual1422at150 actual1422at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1422at170 actual1422at180) (fit_append (x:=10) (y:=10) actual1422at190 actual1422at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1422at210 actual1422at220) (fit_append (x:=10) (y:=10) actual1422at230 actual1422at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1422at250 actual1422at260) (fit_append (x:=10) (y:=10) actual1422at270 actual1422at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1422at290 actual1422at300) (fit_append (x:=10) (y:=12) actual1422at310 (fit_append (x:=10) (y:=2) actual1422at320 actual1422at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1422
