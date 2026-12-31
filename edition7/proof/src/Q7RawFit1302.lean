import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1302

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1302at0 : fitRange 13 0 2 c1302 0 10 = true := by decide +kernel
theorem actual1302at10 : fitRange 13 0 2 c1302 10 10 = true := by decide +kernel
theorem actual1302at20 : fitRange 13 0 2 c1302 20 10 = true := by decide +kernel
theorem actual1302at30 : fitRange 13 0 2 c1302 30 10 = true := by decide +kernel
theorem actual1302at40 : fitRange 13 0 2 c1302 40 10 = true := by decide +kernel
theorem actual1302at50 : fitRange 13 0 2 c1302 50 10 = true := by decide +kernel
theorem actual1302at60 : fitRange 13 0 2 c1302 60 10 = true := by decide +kernel
theorem actual1302at70 : fitRange 13 0 2 c1302 70 10 = true := by decide +kernel
theorem actual1302at80 : fitRange 13 0 2 c1302 80 10 = true := by decide +kernel
theorem actual1302at90 : fitRange 13 0 2 c1302 90 10 = true := by decide +kernel
theorem actual1302at100 : fitRange 13 0 2 c1302 100 10 = true := by decide +kernel
theorem actual1302at110 : fitRange 13 0 2 c1302 110 10 = true := by decide +kernel
theorem actual1302at120 : fitRange 13 0 2 c1302 120 10 = true := by decide +kernel
theorem actual1302at130 : fitRange 13 0 2 c1302 130 10 = true := by decide +kernel
theorem actual1302at140 : fitRange 13 0 2 c1302 140 10 = true := by decide +kernel
theorem actual1302at150 : fitRange 13 0 2 c1302 150 10 = true := by decide +kernel
theorem actual1302at160 : fitRange 13 0 2 c1302 160 10 = true := by decide +kernel
theorem actual1302at170 : fitRange 13 0 2 c1302 170 10 = true := by decide +kernel
theorem actual1302at180 : fitRange 13 0 2 c1302 180 10 = true := by decide +kernel
theorem actual1302at190 : fitRange 13 0 2 c1302 190 10 = true := by decide +kernel
theorem actual1302at200 : fitRange 13 0 2 c1302 200 10 = true := by decide +kernel
theorem actual1302at210 : fitRange 13 0 2 c1302 210 10 = true := by decide +kernel
theorem actual1302at220 : fitRange 13 0 2 c1302 220 10 = true := by decide +kernel
theorem actual1302at230 : fitRange 13 0 2 c1302 230 10 = true := by decide +kernel
theorem actual1302at240 : fitRange 13 0 2 c1302 240 10 = true := by decide +kernel
theorem actual1302at250 : fitRange 13 0 2 c1302 250 10 = true := by decide +kernel
theorem actual1302at260 : fitRange 13 0 2 c1302 260 10 = true := by decide +kernel
theorem actual1302at270 : fitRange 13 0 2 c1302 270 10 = true := by decide +kernel
theorem actual1302at280 : fitRange 13 0 2 c1302 280 10 = true := by decide +kernel
theorem actual1302at290 : fitRange 13 0 2 c1302 290 10 = true := by decide +kernel
theorem actual1302at300 : fitRange 13 0 2 c1302 300 10 = true := by decide +kernel
theorem actual1302at310 : fitRange 13 0 2 c1302 310 10 = true := by decide +kernel
theorem actual1302at320 : fitRange 13 0 2 c1302 320 8 = true := by decide +kernel

theorem fitted1302 : Fitted 13 0 2 c1302 := by
  have h : central 13 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at0 actual1302at10) (fit_append (x:=10) (y:=10) actual1302at20 actual1302at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at40 actual1302at50) (fit_append (x:=10) (y:=10) actual1302at60 actual1302at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at80 actual1302at90) (fit_append (x:=10) (y:=10) actual1302at100 actual1302at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at120 actual1302at130) (fit_append (x:=10) (y:=10) actual1302at140 actual1302at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at160 actual1302at170) (fit_append (x:=10) (y:=10) actual1302at180 actual1302at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at200 actual1302at210) (fit_append (x:=10) (y:=10) actual1302at220 actual1302at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1302at240 actual1302at250) (fit_append (x:=10) (y:=10) actual1302at260 actual1302at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1302at280 actual1302at290) (fit_append (x:=10) (y:=18) actual1302at300 (fit_append (x:=10) (y:=8) actual1302at310 actual1302at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1302
