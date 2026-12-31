import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1322

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1322at0 : fitRange 13 2 2 c1322 0 10 = true := by decide +kernel
theorem actual1322at10 : fitRange 13 2 2 c1322 10 10 = true := by decide +kernel
theorem actual1322at20 : fitRange 13 2 2 c1322 20 10 = true := by decide +kernel
theorem actual1322at30 : fitRange 13 2 2 c1322 30 10 = true := by decide +kernel
theorem actual1322at40 : fitRange 13 2 2 c1322 40 10 = true := by decide +kernel
theorem actual1322at50 : fitRange 13 2 2 c1322 50 10 = true := by decide +kernel
theorem actual1322at60 : fitRange 13 2 2 c1322 60 10 = true := by decide +kernel
theorem actual1322at70 : fitRange 13 2 2 c1322 70 10 = true := by decide +kernel
theorem actual1322at80 : fitRange 13 2 2 c1322 80 10 = true := by decide +kernel
theorem actual1322at90 : fitRange 13 2 2 c1322 90 10 = true := by decide +kernel
theorem actual1322at100 : fitRange 13 2 2 c1322 100 10 = true := by decide +kernel
theorem actual1322at110 : fitRange 13 2 2 c1322 110 10 = true := by decide +kernel
theorem actual1322at120 : fitRange 13 2 2 c1322 120 10 = true := by decide +kernel
theorem actual1322at130 : fitRange 13 2 2 c1322 130 10 = true := by decide +kernel
theorem actual1322at140 : fitRange 13 2 2 c1322 140 10 = true := by decide +kernel
theorem actual1322at150 : fitRange 13 2 2 c1322 150 10 = true := by decide +kernel
theorem actual1322at160 : fitRange 13 2 2 c1322 160 10 = true := by decide +kernel
theorem actual1322at170 : fitRange 13 2 2 c1322 170 10 = true := by decide +kernel
theorem actual1322at180 : fitRange 13 2 2 c1322 180 10 = true := by decide +kernel
theorem actual1322at190 : fitRange 13 2 2 c1322 190 10 = true := by decide +kernel
theorem actual1322at200 : fitRange 13 2 2 c1322 200 10 = true := by decide +kernel
theorem actual1322at210 : fitRange 13 2 2 c1322 210 10 = true := by decide +kernel
theorem actual1322at220 : fitRange 13 2 2 c1322 220 10 = true := by decide +kernel
theorem actual1322at230 : fitRange 13 2 2 c1322 230 10 = true := by decide +kernel
theorem actual1322at240 : fitRange 13 2 2 c1322 240 10 = true := by decide +kernel
theorem actual1322at250 : fitRange 13 2 2 c1322 250 10 = true := by decide +kernel
theorem actual1322at260 : fitRange 13 2 2 c1322 260 10 = true := by decide +kernel
theorem actual1322at270 : fitRange 13 2 2 c1322 270 10 = true := by decide +kernel
theorem actual1322at280 : fitRange 13 2 2 c1322 280 10 = true := by decide +kernel
theorem actual1322at290 : fitRange 13 2 2 c1322 290 10 = true := by decide +kernel
theorem actual1322at300 : fitRange 13 2 2 c1322 300 10 = true := by decide +kernel
theorem actual1322at310 : fitRange 13 2 2 c1322 310 10 = true := by decide +kernel
theorem actual1322at320 : fitRange 13 2 2 c1322 320 8 = true := by decide +kernel

theorem fitted1322 : Fitted 13 2 2 c1322 := by
  have h : central 13 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at0 actual1322at10) (fit_append (x:=10) (y:=10) actual1322at20 actual1322at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at40 actual1322at50) (fit_append (x:=10) (y:=10) actual1322at60 actual1322at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at80 actual1322at90) (fit_append (x:=10) (y:=10) actual1322at100 actual1322at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at120 actual1322at130) (fit_append (x:=10) (y:=10) actual1322at140 actual1322at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at160 actual1322at170) (fit_append (x:=10) (y:=10) actual1322at180 actual1322at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at200 actual1322at210) (fit_append (x:=10) (y:=10) actual1322at220 actual1322at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1322at240 actual1322at250) (fit_append (x:=10) (y:=10) actual1322at260 actual1322at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1322at280 actual1322at290) (fit_append (x:=10) (y:=18) actual1322at300 (fit_append (x:=10) (y:=8) actual1322at310 actual1322at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1322
