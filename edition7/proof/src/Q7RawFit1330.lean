import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1330

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1330at0 : fitRange 13 3 0 c1330 0 10 = true := by decide +kernel
theorem actual1330at10 : fitRange 13 3 0 c1330 10 10 = true := by decide +kernel
theorem actual1330at20 : fitRange 13 3 0 c1330 20 10 = true := by decide +kernel
theorem actual1330at30 : fitRange 13 3 0 c1330 30 10 = true := by decide +kernel
theorem actual1330at40 : fitRange 13 3 0 c1330 40 10 = true := by decide +kernel
theorem actual1330at50 : fitRange 13 3 0 c1330 50 10 = true := by decide +kernel
theorem actual1330at60 : fitRange 13 3 0 c1330 60 10 = true := by decide +kernel
theorem actual1330at70 : fitRange 13 3 0 c1330 70 10 = true := by decide +kernel
theorem actual1330at80 : fitRange 13 3 0 c1330 80 10 = true := by decide +kernel
theorem actual1330at90 : fitRange 13 3 0 c1330 90 10 = true := by decide +kernel
theorem actual1330at100 : fitRange 13 3 0 c1330 100 10 = true := by decide +kernel
theorem actual1330at110 : fitRange 13 3 0 c1330 110 10 = true := by decide +kernel
theorem actual1330at120 : fitRange 13 3 0 c1330 120 10 = true := by decide +kernel
theorem actual1330at130 : fitRange 13 3 0 c1330 130 10 = true := by decide +kernel
theorem actual1330at140 : fitRange 13 3 0 c1330 140 10 = true := by decide +kernel
theorem actual1330at150 : fitRange 13 3 0 c1330 150 10 = true := by decide +kernel
theorem actual1330at160 : fitRange 13 3 0 c1330 160 10 = true := by decide +kernel
theorem actual1330at170 : fitRange 13 3 0 c1330 170 10 = true := by decide +kernel
theorem actual1330at180 : fitRange 13 3 0 c1330 180 10 = true := by decide +kernel
theorem actual1330at190 : fitRange 13 3 0 c1330 190 10 = true := by decide +kernel
theorem actual1330at200 : fitRange 13 3 0 c1330 200 10 = true := by decide +kernel
theorem actual1330at210 : fitRange 13 3 0 c1330 210 10 = true := by decide +kernel
theorem actual1330at220 : fitRange 13 3 0 c1330 220 10 = true := by decide +kernel
theorem actual1330at230 : fitRange 13 3 0 c1330 230 10 = true := by decide +kernel
theorem actual1330at240 : fitRange 13 3 0 c1330 240 10 = true := by decide +kernel
theorem actual1330at250 : fitRange 13 3 0 c1330 250 10 = true := by decide +kernel
theorem actual1330at260 : fitRange 13 3 0 c1330 260 10 = true := by decide +kernel
theorem actual1330at270 : fitRange 13 3 0 c1330 270 10 = true := by decide +kernel
theorem actual1330at280 : fitRange 13 3 0 c1330 280 10 = true := by decide +kernel
theorem actual1330at290 : fitRange 13 3 0 c1330 290 10 = true := by decide +kernel
theorem actual1330at300 : fitRange 13 3 0 c1330 300 10 = true := by decide +kernel
theorem actual1330at310 : fitRange 13 3 0 c1330 310 10 = true := by decide +kernel
theorem actual1330at320 : fitRange 13 3 0 c1330 320 8 = true := by decide +kernel

theorem fitted1330 : Fitted 13 3 0 c1330 := by
  have h : central 13 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at0 actual1330at10) (fit_append (x:=10) (y:=10) actual1330at20 actual1330at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at40 actual1330at50) (fit_append (x:=10) (y:=10) actual1330at60 actual1330at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at80 actual1330at90) (fit_append (x:=10) (y:=10) actual1330at100 actual1330at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at120 actual1330at130) (fit_append (x:=10) (y:=10) actual1330at140 actual1330at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at160 actual1330at170) (fit_append (x:=10) (y:=10) actual1330at180 actual1330at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at200 actual1330at210) (fit_append (x:=10) (y:=10) actual1330at220 actual1330at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1330at240 actual1330at250) (fit_append (x:=10) (y:=10) actual1330at260 actual1330at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1330at280 actual1330at290) (fit_append (x:=10) (y:=18) actual1330at300 (fit_append (x:=10) (y:=8) actual1330at310 actual1330at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1330
