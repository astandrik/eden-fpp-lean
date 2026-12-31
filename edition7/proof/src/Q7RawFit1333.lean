import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1333

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1333at0 : fitRange 13 3 3 c1333 0 10 = true := by decide +kernel
theorem actual1333at10 : fitRange 13 3 3 c1333 10 10 = true := by decide +kernel
theorem actual1333at20 : fitRange 13 3 3 c1333 20 10 = true := by decide +kernel
theorem actual1333at30 : fitRange 13 3 3 c1333 30 10 = true := by decide +kernel
theorem actual1333at40 : fitRange 13 3 3 c1333 40 10 = true := by decide +kernel
theorem actual1333at50 : fitRange 13 3 3 c1333 50 10 = true := by decide +kernel
theorem actual1333at60 : fitRange 13 3 3 c1333 60 10 = true := by decide +kernel
theorem actual1333at70 : fitRange 13 3 3 c1333 70 10 = true := by decide +kernel
theorem actual1333at80 : fitRange 13 3 3 c1333 80 10 = true := by decide +kernel
theorem actual1333at90 : fitRange 13 3 3 c1333 90 10 = true := by decide +kernel
theorem actual1333at100 : fitRange 13 3 3 c1333 100 10 = true := by decide +kernel
theorem actual1333at110 : fitRange 13 3 3 c1333 110 10 = true := by decide +kernel
theorem actual1333at120 : fitRange 13 3 3 c1333 120 10 = true := by decide +kernel
theorem actual1333at130 : fitRange 13 3 3 c1333 130 10 = true := by decide +kernel
theorem actual1333at140 : fitRange 13 3 3 c1333 140 10 = true := by decide +kernel
theorem actual1333at150 : fitRange 13 3 3 c1333 150 10 = true := by decide +kernel
theorem actual1333at160 : fitRange 13 3 3 c1333 160 10 = true := by decide +kernel
theorem actual1333at170 : fitRange 13 3 3 c1333 170 10 = true := by decide +kernel
theorem actual1333at180 : fitRange 13 3 3 c1333 180 10 = true := by decide +kernel
theorem actual1333at190 : fitRange 13 3 3 c1333 190 10 = true := by decide +kernel
theorem actual1333at200 : fitRange 13 3 3 c1333 200 10 = true := by decide +kernel
theorem actual1333at210 : fitRange 13 3 3 c1333 210 10 = true := by decide +kernel
theorem actual1333at220 : fitRange 13 3 3 c1333 220 10 = true := by decide +kernel
theorem actual1333at230 : fitRange 13 3 3 c1333 230 10 = true := by decide +kernel
theorem actual1333at240 : fitRange 13 3 3 c1333 240 10 = true := by decide +kernel
theorem actual1333at250 : fitRange 13 3 3 c1333 250 10 = true := by decide +kernel
theorem actual1333at260 : fitRange 13 3 3 c1333 260 10 = true := by decide +kernel
theorem actual1333at270 : fitRange 13 3 3 c1333 270 10 = true := by decide +kernel
theorem actual1333at280 : fitRange 13 3 3 c1333 280 10 = true := by decide +kernel
theorem actual1333at290 : fitRange 13 3 3 c1333 290 10 = true := by decide +kernel
theorem actual1333at300 : fitRange 13 3 3 c1333 300 10 = true := by decide +kernel
theorem actual1333at310 : fitRange 13 3 3 c1333 310 10 = true := by decide +kernel
theorem actual1333at320 : fitRange 13 3 3 c1333 320 8 = true := by decide +kernel

theorem fitted1333 : Fitted 13 3 3 c1333 := by
  have h : central 13 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at0 actual1333at10) (fit_append (x:=10) (y:=10) actual1333at20 actual1333at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at40 actual1333at50) (fit_append (x:=10) (y:=10) actual1333at60 actual1333at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at80 actual1333at90) (fit_append (x:=10) (y:=10) actual1333at100 actual1333at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at120 actual1333at130) (fit_append (x:=10) (y:=10) actual1333at140 actual1333at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at160 actual1333at170) (fit_append (x:=10) (y:=10) actual1333at180 actual1333at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at200 actual1333at210) (fit_append (x:=10) (y:=10) actual1333at220 actual1333at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1333at240 actual1333at250) (fit_append (x:=10) (y:=10) actual1333at260 actual1333at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1333at280 actual1333at290) (fit_append (x:=10) (y:=18) actual1333at300 (fit_append (x:=10) (y:=8) actual1333at310 actual1333at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1333
