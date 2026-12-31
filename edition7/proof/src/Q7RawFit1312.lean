import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1312

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1312at0 : fitRange 13 1 2 c1312 0 10 = true := by decide +kernel
theorem actual1312at10 : fitRange 13 1 2 c1312 10 10 = true := by decide +kernel
theorem actual1312at20 : fitRange 13 1 2 c1312 20 10 = true := by decide +kernel
theorem actual1312at30 : fitRange 13 1 2 c1312 30 10 = true := by decide +kernel
theorem actual1312at40 : fitRange 13 1 2 c1312 40 10 = true := by decide +kernel
theorem actual1312at50 : fitRange 13 1 2 c1312 50 10 = true := by decide +kernel
theorem actual1312at60 : fitRange 13 1 2 c1312 60 10 = true := by decide +kernel
theorem actual1312at70 : fitRange 13 1 2 c1312 70 10 = true := by decide +kernel
theorem actual1312at80 : fitRange 13 1 2 c1312 80 10 = true := by decide +kernel
theorem actual1312at90 : fitRange 13 1 2 c1312 90 10 = true := by decide +kernel
theorem actual1312at100 : fitRange 13 1 2 c1312 100 10 = true := by decide +kernel
theorem actual1312at110 : fitRange 13 1 2 c1312 110 10 = true := by decide +kernel
theorem actual1312at120 : fitRange 13 1 2 c1312 120 10 = true := by decide +kernel
theorem actual1312at130 : fitRange 13 1 2 c1312 130 10 = true := by decide +kernel
theorem actual1312at140 : fitRange 13 1 2 c1312 140 10 = true := by decide +kernel
theorem actual1312at150 : fitRange 13 1 2 c1312 150 10 = true := by decide +kernel
theorem actual1312at160 : fitRange 13 1 2 c1312 160 10 = true := by decide +kernel
theorem actual1312at170 : fitRange 13 1 2 c1312 170 10 = true := by decide +kernel
theorem actual1312at180 : fitRange 13 1 2 c1312 180 10 = true := by decide +kernel
theorem actual1312at190 : fitRange 13 1 2 c1312 190 10 = true := by decide +kernel
theorem actual1312at200 : fitRange 13 1 2 c1312 200 10 = true := by decide +kernel
theorem actual1312at210 : fitRange 13 1 2 c1312 210 10 = true := by decide +kernel
theorem actual1312at220 : fitRange 13 1 2 c1312 220 10 = true := by decide +kernel
theorem actual1312at230 : fitRange 13 1 2 c1312 230 10 = true := by decide +kernel
theorem actual1312at240 : fitRange 13 1 2 c1312 240 10 = true := by decide +kernel
theorem actual1312at250 : fitRange 13 1 2 c1312 250 10 = true := by decide +kernel
theorem actual1312at260 : fitRange 13 1 2 c1312 260 10 = true := by decide +kernel
theorem actual1312at270 : fitRange 13 1 2 c1312 270 10 = true := by decide +kernel
theorem actual1312at280 : fitRange 13 1 2 c1312 280 10 = true := by decide +kernel
theorem actual1312at290 : fitRange 13 1 2 c1312 290 10 = true := by decide +kernel
theorem actual1312at300 : fitRange 13 1 2 c1312 300 10 = true := by decide +kernel
theorem actual1312at310 : fitRange 13 1 2 c1312 310 10 = true := by decide +kernel
theorem actual1312at320 : fitRange 13 1 2 c1312 320 8 = true := by decide +kernel

theorem fitted1312 : Fitted 13 1 2 c1312 := by
  have h : central 13 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at0 actual1312at10) (fit_append (x:=10) (y:=10) actual1312at20 actual1312at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at40 actual1312at50) (fit_append (x:=10) (y:=10) actual1312at60 actual1312at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at80 actual1312at90) (fit_append (x:=10) (y:=10) actual1312at100 actual1312at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at120 actual1312at130) (fit_append (x:=10) (y:=10) actual1312at140 actual1312at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at160 actual1312at170) (fit_append (x:=10) (y:=10) actual1312at180 actual1312at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at200 actual1312at210) (fit_append (x:=10) (y:=10) actual1312at220 actual1312at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1312at240 actual1312at250) (fit_append (x:=10) (y:=10) actual1312at260 actual1312at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1312at280 actual1312at290) (fit_append (x:=10) (y:=18) actual1312at300 (fit_append (x:=10) (y:=8) actual1312at310 actual1312at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1312
