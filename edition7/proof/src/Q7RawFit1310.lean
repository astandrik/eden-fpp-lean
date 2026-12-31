import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1310

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1310at0 : fitRange 13 1 0 c1310 0 10 = true := by decide +kernel
theorem actual1310at10 : fitRange 13 1 0 c1310 10 10 = true := by decide +kernel
theorem actual1310at20 : fitRange 13 1 0 c1310 20 10 = true := by decide +kernel
theorem actual1310at30 : fitRange 13 1 0 c1310 30 10 = true := by decide +kernel
theorem actual1310at40 : fitRange 13 1 0 c1310 40 10 = true := by decide +kernel
theorem actual1310at50 : fitRange 13 1 0 c1310 50 10 = true := by decide +kernel
theorem actual1310at60 : fitRange 13 1 0 c1310 60 10 = true := by decide +kernel
theorem actual1310at70 : fitRange 13 1 0 c1310 70 10 = true := by decide +kernel
theorem actual1310at80 : fitRange 13 1 0 c1310 80 10 = true := by decide +kernel
theorem actual1310at90 : fitRange 13 1 0 c1310 90 10 = true := by decide +kernel
theorem actual1310at100 : fitRange 13 1 0 c1310 100 10 = true := by decide +kernel
theorem actual1310at110 : fitRange 13 1 0 c1310 110 10 = true := by decide +kernel
theorem actual1310at120 : fitRange 13 1 0 c1310 120 10 = true := by decide +kernel
theorem actual1310at130 : fitRange 13 1 0 c1310 130 10 = true := by decide +kernel
theorem actual1310at140 : fitRange 13 1 0 c1310 140 10 = true := by decide +kernel
theorem actual1310at150 : fitRange 13 1 0 c1310 150 10 = true := by decide +kernel
theorem actual1310at160 : fitRange 13 1 0 c1310 160 10 = true := by decide +kernel
theorem actual1310at170 : fitRange 13 1 0 c1310 170 10 = true := by decide +kernel
theorem actual1310at180 : fitRange 13 1 0 c1310 180 10 = true := by decide +kernel
theorem actual1310at190 : fitRange 13 1 0 c1310 190 10 = true := by decide +kernel
theorem actual1310at200 : fitRange 13 1 0 c1310 200 10 = true := by decide +kernel
theorem actual1310at210 : fitRange 13 1 0 c1310 210 10 = true := by decide +kernel
theorem actual1310at220 : fitRange 13 1 0 c1310 220 10 = true := by decide +kernel
theorem actual1310at230 : fitRange 13 1 0 c1310 230 10 = true := by decide +kernel
theorem actual1310at240 : fitRange 13 1 0 c1310 240 10 = true := by decide +kernel
theorem actual1310at250 : fitRange 13 1 0 c1310 250 10 = true := by decide +kernel
theorem actual1310at260 : fitRange 13 1 0 c1310 260 10 = true := by decide +kernel
theorem actual1310at270 : fitRange 13 1 0 c1310 270 10 = true := by decide +kernel
theorem actual1310at280 : fitRange 13 1 0 c1310 280 10 = true := by decide +kernel
theorem actual1310at290 : fitRange 13 1 0 c1310 290 10 = true := by decide +kernel
theorem actual1310at300 : fitRange 13 1 0 c1310 300 10 = true := by decide +kernel
theorem actual1310at310 : fitRange 13 1 0 c1310 310 10 = true := by decide +kernel
theorem actual1310at320 : fitRange 13 1 0 c1310 320 8 = true := by decide +kernel

theorem fitted1310 : Fitted 13 1 0 c1310 := by
  have h : central 13 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at0 actual1310at10) (fit_append (x:=10) (y:=10) actual1310at20 actual1310at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at40 actual1310at50) (fit_append (x:=10) (y:=10) actual1310at60 actual1310at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at80 actual1310at90) (fit_append (x:=10) (y:=10) actual1310at100 actual1310at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at120 actual1310at130) (fit_append (x:=10) (y:=10) actual1310at140 actual1310at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at160 actual1310at170) (fit_append (x:=10) (y:=10) actual1310at180 actual1310at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at200 actual1310at210) (fit_append (x:=10) (y:=10) actual1310at220 actual1310at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1310at240 actual1310at250) (fit_append (x:=10) (y:=10) actual1310at260 actual1310at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1310at280 actual1310at290) (fit_append (x:=10) (y:=18) actual1310at300 (fit_append (x:=10) (y:=8) actual1310at310 actual1310at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1310
