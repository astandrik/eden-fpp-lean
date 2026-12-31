import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1332

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1332at0 : fitRange 13 3 2 c1332 0 10 = true := by decide +kernel
theorem actual1332at10 : fitRange 13 3 2 c1332 10 10 = true := by decide +kernel
theorem actual1332at20 : fitRange 13 3 2 c1332 20 10 = true := by decide +kernel
theorem actual1332at30 : fitRange 13 3 2 c1332 30 10 = true := by decide +kernel
theorem actual1332at40 : fitRange 13 3 2 c1332 40 10 = true := by decide +kernel
theorem actual1332at50 : fitRange 13 3 2 c1332 50 10 = true := by decide +kernel
theorem actual1332at60 : fitRange 13 3 2 c1332 60 10 = true := by decide +kernel
theorem actual1332at70 : fitRange 13 3 2 c1332 70 10 = true := by decide +kernel
theorem actual1332at80 : fitRange 13 3 2 c1332 80 10 = true := by decide +kernel
theorem actual1332at90 : fitRange 13 3 2 c1332 90 10 = true := by decide +kernel
theorem actual1332at100 : fitRange 13 3 2 c1332 100 10 = true := by decide +kernel
theorem actual1332at110 : fitRange 13 3 2 c1332 110 10 = true := by decide +kernel
theorem actual1332at120 : fitRange 13 3 2 c1332 120 10 = true := by decide +kernel
theorem actual1332at130 : fitRange 13 3 2 c1332 130 10 = true := by decide +kernel
theorem actual1332at140 : fitRange 13 3 2 c1332 140 10 = true := by decide +kernel
theorem actual1332at150 : fitRange 13 3 2 c1332 150 10 = true := by decide +kernel
theorem actual1332at160 : fitRange 13 3 2 c1332 160 10 = true := by decide +kernel
theorem actual1332at170 : fitRange 13 3 2 c1332 170 10 = true := by decide +kernel
theorem actual1332at180 : fitRange 13 3 2 c1332 180 10 = true := by decide +kernel
theorem actual1332at190 : fitRange 13 3 2 c1332 190 10 = true := by decide +kernel
theorem actual1332at200 : fitRange 13 3 2 c1332 200 10 = true := by decide +kernel
theorem actual1332at210 : fitRange 13 3 2 c1332 210 10 = true := by decide +kernel
theorem actual1332at220 : fitRange 13 3 2 c1332 220 10 = true := by decide +kernel
theorem actual1332at230 : fitRange 13 3 2 c1332 230 10 = true := by decide +kernel
theorem actual1332at240 : fitRange 13 3 2 c1332 240 10 = true := by decide +kernel
theorem actual1332at250 : fitRange 13 3 2 c1332 250 10 = true := by decide +kernel
theorem actual1332at260 : fitRange 13 3 2 c1332 260 10 = true := by decide +kernel
theorem actual1332at270 : fitRange 13 3 2 c1332 270 10 = true := by decide +kernel
theorem actual1332at280 : fitRange 13 3 2 c1332 280 10 = true := by decide +kernel
theorem actual1332at290 : fitRange 13 3 2 c1332 290 10 = true := by decide +kernel
theorem actual1332at300 : fitRange 13 3 2 c1332 300 10 = true := by decide +kernel
theorem actual1332at310 : fitRange 13 3 2 c1332 310 10 = true := by decide +kernel
theorem actual1332at320 : fitRange 13 3 2 c1332 320 8 = true := by decide +kernel

theorem fitted1332 : Fitted 13 3 2 c1332 := by
  have h : central 13 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at0 actual1332at10) (fit_append (x:=10) (y:=10) actual1332at20 actual1332at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at40 actual1332at50) (fit_append (x:=10) (y:=10) actual1332at60 actual1332at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at80 actual1332at90) (fit_append (x:=10) (y:=10) actual1332at100 actual1332at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at120 actual1332at130) (fit_append (x:=10) (y:=10) actual1332at140 actual1332at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at160 actual1332at170) (fit_append (x:=10) (y:=10) actual1332at180 actual1332at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at200 actual1332at210) (fit_append (x:=10) (y:=10) actual1332at220 actual1332at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1332at240 actual1332at250) (fit_append (x:=10) (y:=10) actual1332at260 actual1332at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1332at280 actual1332at290) (fit_append (x:=10) (y:=18) actual1332at300 (fit_append (x:=10) (y:=8) actual1332at310 actual1332at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1332
