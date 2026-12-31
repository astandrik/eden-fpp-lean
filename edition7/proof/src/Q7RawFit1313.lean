import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1313

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1313at0 : fitRange 13 1 3 c1313 0 10 = true := by decide +kernel
theorem actual1313at10 : fitRange 13 1 3 c1313 10 10 = true := by decide +kernel
theorem actual1313at20 : fitRange 13 1 3 c1313 20 10 = true := by decide +kernel
theorem actual1313at30 : fitRange 13 1 3 c1313 30 10 = true := by decide +kernel
theorem actual1313at40 : fitRange 13 1 3 c1313 40 10 = true := by decide +kernel
theorem actual1313at50 : fitRange 13 1 3 c1313 50 10 = true := by decide +kernel
theorem actual1313at60 : fitRange 13 1 3 c1313 60 10 = true := by decide +kernel
theorem actual1313at70 : fitRange 13 1 3 c1313 70 10 = true := by decide +kernel
theorem actual1313at80 : fitRange 13 1 3 c1313 80 10 = true := by decide +kernel
theorem actual1313at90 : fitRange 13 1 3 c1313 90 10 = true := by decide +kernel
theorem actual1313at100 : fitRange 13 1 3 c1313 100 10 = true := by decide +kernel
theorem actual1313at110 : fitRange 13 1 3 c1313 110 10 = true := by decide +kernel
theorem actual1313at120 : fitRange 13 1 3 c1313 120 10 = true := by decide +kernel
theorem actual1313at130 : fitRange 13 1 3 c1313 130 10 = true := by decide +kernel
theorem actual1313at140 : fitRange 13 1 3 c1313 140 10 = true := by decide +kernel
theorem actual1313at150 : fitRange 13 1 3 c1313 150 10 = true := by decide +kernel
theorem actual1313at160 : fitRange 13 1 3 c1313 160 10 = true := by decide +kernel
theorem actual1313at170 : fitRange 13 1 3 c1313 170 10 = true := by decide +kernel
theorem actual1313at180 : fitRange 13 1 3 c1313 180 10 = true := by decide +kernel
theorem actual1313at190 : fitRange 13 1 3 c1313 190 10 = true := by decide +kernel
theorem actual1313at200 : fitRange 13 1 3 c1313 200 10 = true := by decide +kernel
theorem actual1313at210 : fitRange 13 1 3 c1313 210 10 = true := by decide +kernel
theorem actual1313at220 : fitRange 13 1 3 c1313 220 10 = true := by decide +kernel
theorem actual1313at230 : fitRange 13 1 3 c1313 230 10 = true := by decide +kernel
theorem actual1313at240 : fitRange 13 1 3 c1313 240 10 = true := by decide +kernel
theorem actual1313at250 : fitRange 13 1 3 c1313 250 10 = true := by decide +kernel
theorem actual1313at260 : fitRange 13 1 3 c1313 260 10 = true := by decide +kernel
theorem actual1313at270 : fitRange 13 1 3 c1313 270 10 = true := by decide +kernel
theorem actual1313at280 : fitRange 13 1 3 c1313 280 10 = true := by decide +kernel
theorem actual1313at290 : fitRange 13 1 3 c1313 290 10 = true := by decide +kernel
theorem actual1313at300 : fitRange 13 1 3 c1313 300 10 = true := by decide +kernel
theorem actual1313at310 : fitRange 13 1 3 c1313 310 10 = true := by decide +kernel
theorem actual1313at320 : fitRange 13 1 3 c1313 320 8 = true := by decide +kernel

theorem fitted1313 : Fitted 13 1 3 c1313 := by
  have h : central 13 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at0 actual1313at10) (fit_append (x:=10) (y:=10) actual1313at20 actual1313at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at40 actual1313at50) (fit_append (x:=10) (y:=10) actual1313at60 actual1313at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at80 actual1313at90) (fit_append (x:=10) (y:=10) actual1313at100 actual1313at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at120 actual1313at130) (fit_append (x:=10) (y:=10) actual1313at140 actual1313at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at160 actual1313at170) (fit_append (x:=10) (y:=10) actual1313at180 actual1313at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at200 actual1313at210) (fit_append (x:=10) (y:=10) actual1313at220 actual1313at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1313at240 actual1313at250) (fit_append (x:=10) (y:=10) actual1313at260 actual1313at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1313at280 actual1313at290) (fit_append (x:=10) (y:=18) actual1313at300 (fit_append (x:=10) (y:=8) actual1313at310 actual1313at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1313
