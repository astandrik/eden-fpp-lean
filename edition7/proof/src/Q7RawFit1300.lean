import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1300

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1300at0 : fitRange 13 0 0 c1300 0 10 = true := by decide +kernel
theorem actual1300at10 : fitRange 13 0 0 c1300 10 10 = true := by decide +kernel
theorem actual1300at20 : fitRange 13 0 0 c1300 20 10 = true := by decide +kernel
theorem actual1300at30 : fitRange 13 0 0 c1300 30 10 = true := by decide +kernel
theorem actual1300at40 : fitRange 13 0 0 c1300 40 10 = true := by decide +kernel
theorem actual1300at50 : fitRange 13 0 0 c1300 50 10 = true := by decide +kernel
theorem actual1300at60 : fitRange 13 0 0 c1300 60 10 = true := by decide +kernel
theorem actual1300at70 : fitRange 13 0 0 c1300 70 10 = true := by decide +kernel
theorem actual1300at80 : fitRange 13 0 0 c1300 80 10 = true := by decide +kernel
theorem actual1300at90 : fitRange 13 0 0 c1300 90 10 = true := by decide +kernel
theorem actual1300at100 : fitRange 13 0 0 c1300 100 10 = true := by decide +kernel
theorem actual1300at110 : fitRange 13 0 0 c1300 110 10 = true := by decide +kernel
theorem actual1300at120 : fitRange 13 0 0 c1300 120 10 = true := by decide +kernel
theorem actual1300at130 : fitRange 13 0 0 c1300 130 10 = true := by decide +kernel
theorem actual1300at140 : fitRange 13 0 0 c1300 140 10 = true := by decide +kernel
theorem actual1300at150 : fitRange 13 0 0 c1300 150 10 = true := by decide +kernel
theorem actual1300at160 : fitRange 13 0 0 c1300 160 10 = true := by decide +kernel
theorem actual1300at170 : fitRange 13 0 0 c1300 170 10 = true := by decide +kernel
theorem actual1300at180 : fitRange 13 0 0 c1300 180 10 = true := by decide +kernel
theorem actual1300at190 : fitRange 13 0 0 c1300 190 10 = true := by decide +kernel
theorem actual1300at200 : fitRange 13 0 0 c1300 200 10 = true := by decide +kernel
theorem actual1300at210 : fitRange 13 0 0 c1300 210 10 = true := by decide +kernel
theorem actual1300at220 : fitRange 13 0 0 c1300 220 10 = true := by decide +kernel
theorem actual1300at230 : fitRange 13 0 0 c1300 230 10 = true := by decide +kernel
theorem actual1300at240 : fitRange 13 0 0 c1300 240 10 = true := by decide +kernel
theorem actual1300at250 : fitRange 13 0 0 c1300 250 10 = true := by decide +kernel
theorem actual1300at260 : fitRange 13 0 0 c1300 260 10 = true := by decide +kernel
theorem actual1300at270 : fitRange 13 0 0 c1300 270 10 = true := by decide +kernel
theorem actual1300at280 : fitRange 13 0 0 c1300 280 10 = true := by decide +kernel
theorem actual1300at290 : fitRange 13 0 0 c1300 290 10 = true := by decide +kernel
theorem actual1300at300 : fitRange 13 0 0 c1300 300 10 = true := by decide +kernel
theorem actual1300at310 : fitRange 13 0 0 c1300 310 10 = true := by decide +kernel
theorem actual1300at320 : fitRange 13 0 0 c1300 320 8 = true := by decide +kernel

theorem fitted1300 : Fitted 13 0 0 c1300 := by
  have h : central 13 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at0 actual1300at10) (fit_append (x:=10) (y:=10) actual1300at20 actual1300at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at40 actual1300at50) (fit_append (x:=10) (y:=10) actual1300at60 actual1300at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at80 actual1300at90) (fit_append (x:=10) (y:=10) actual1300at100 actual1300at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at120 actual1300at130) (fit_append (x:=10) (y:=10) actual1300at140 actual1300at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at160 actual1300at170) (fit_append (x:=10) (y:=10) actual1300at180 actual1300at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at200 actual1300at210) (fit_append (x:=10) (y:=10) actual1300at220 actual1300at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1300at240 actual1300at250) (fit_append (x:=10) (y:=10) actual1300at260 actual1300at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1300at280 actual1300at290) (fit_append (x:=10) (y:=18) actual1300at300 (fit_append (x:=10) (y:=8) actual1300at310 actual1300at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1300
