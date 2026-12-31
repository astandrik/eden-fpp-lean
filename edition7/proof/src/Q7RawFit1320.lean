import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1320

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1320at0 : fitRange 13 2 0 c1320 0 10 = true := by decide +kernel
theorem actual1320at10 : fitRange 13 2 0 c1320 10 10 = true := by decide +kernel
theorem actual1320at20 : fitRange 13 2 0 c1320 20 10 = true := by decide +kernel
theorem actual1320at30 : fitRange 13 2 0 c1320 30 10 = true := by decide +kernel
theorem actual1320at40 : fitRange 13 2 0 c1320 40 10 = true := by decide +kernel
theorem actual1320at50 : fitRange 13 2 0 c1320 50 10 = true := by decide +kernel
theorem actual1320at60 : fitRange 13 2 0 c1320 60 10 = true := by decide +kernel
theorem actual1320at70 : fitRange 13 2 0 c1320 70 10 = true := by decide +kernel
theorem actual1320at80 : fitRange 13 2 0 c1320 80 10 = true := by decide +kernel
theorem actual1320at90 : fitRange 13 2 0 c1320 90 10 = true := by decide +kernel
theorem actual1320at100 : fitRange 13 2 0 c1320 100 10 = true := by decide +kernel
theorem actual1320at110 : fitRange 13 2 0 c1320 110 10 = true := by decide +kernel
theorem actual1320at120 : fitRange 13 2 0 c1320 120 10 = true := by decide +kernel
theorem actual1320at130 : fitRange 13 2 0 c1320 130 10 = true := by decide +kernel
theorem actual1320at140 : fitRange 13 2 0 c1320 140 10 = true := by decide +kernel
theorem actual1320at150 : fitRange 13 2 0 c1320 150 10 = true := by decide +kernel
theorem actual1320at160 : fitRange 13 2 0 c1320 160 10 = true := by decide +kernel
theorem actual1320at170 : fitRange 13 2 0 c1320 170 10 = true := by decide +kernel
theorem actual1320at180 : fitRange 13 2 0 c1320 180 10 = true := by decide +kernel
theorem actual1320at190 : fitRange 13 2 0 c1320 190 10 = true := by decide +kernel
theorem actual1320at200 : fitRange 13 2 0 c1320 200 10 = true := by decide +kernel
theorem actual1320at210 : fitRange 13 2 0 c1320 210 10 = true := by decide +kernel
theorem actual1320at220 : fitRange 13 2 0 c1320 220 10 = true := by decide +kernel
theorem actual1320at230 : fitRange 13 2 0 c1320 230 10 = true := by decide +kernel
theorem actual1320at240 : fitRange 13 2 0 c1320 240 10 = true := by decide +kernel
theorem actual1320at250 : fitRange 13 2 0 c1320 250 10 = true := by decide +kernel
theorem actual1320at260 : fitRange 13 2 0 c1320 260 10 = true := by decide +kernel
theorem actual1320at270 : fitRange 13 2 0 c1320 270 10 = true := by decide +kernel
theorem actual1320at280 : fitRange 13 2 0 c1320 280 10 = true := by decide +kernel
theorem actual1320at290 : fitRange 13 2 0 c1320 290 10 = true := by decide +kernel
theorem actual1320at300 : fitRange 13 2 0 c1320 300 10 = true := by decide +kernel
theorem actual1320at310 : fitRange 13 2 0 c1320 310 10 = true := by decide +kernel
theorem actual1320at320 : fitRange 13 2 0 c1320 320 8 = true := by decide +kernel

theorem fitted1320 : Fitted 13 2 0 c1320 := by
  have h : central 13 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at0 actual1320at10) (fit_append (x:=10) (y:=10) actual1320at20 actual1320at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at40 actual1320at50) (fit_append (x:=10) (y:=10) actual1320at60 actual1320at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at80 actual1320at90) (fit_append (x:=10) (y:=10) actual1320at100 actual1320at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at120 actual1320at130) (fit_append (x:=10) (y:=10) actual1320at140 actual1320at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at160 actual1320at170) (fit_append (x:=10) (y:=10) actual1320at180 actual1320at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at200 actual1320at210) (fit_append (x:=10) (y:=10) actual1320at220 actual1320at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1320at240 actual1320at250) (fit_append (x:=10) (y:=10) actual1320at260 actual1320at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1320at280 actual1320at290) (fit_append (x:=10) (y:=18) actual1320at300 (fit_append (x:=10) (y:=8) actual1320at310 actual1320at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1320
