import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1321

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1321at0 : fitRange 13 2 1 c1321 0 10 = true := by decide +kernel
theorem actual1321at10 : fitRange 13 2 1 c1321 10 10 = true := by decide +kernel
theorem actual1321at20 : fitRange 13 2 1 c1321 20 10 = true := by decide +kernel
theorem actual1321at30 : fitRange 13 2 1 c1321 30 10 = true := by decide +kernel
theorem actual1321at40 : fitRange 13 2 1 c1321 40 10 = true := by decide +kernel
theorem actual1321at50 : fitRange 13 2 1 c1321 50 10 = true := by decide +kernel
theorem actual1321at60 : fitRange 13 2 1 c1321 60 10 = true := by decide +kernel
theorem actual1321at70 : fitRange 13 2 1 c1321 70 10 = true := by decide +kernel
theorem actual1321at80 : fitRange 13 2 1 c1321 80 10 = true := by decide +kernel
theorem actual1321at90 : fitRange 13 2 1 c1321 90 10 = true := by decide +kernel
theorem actual1321at100 : fitRange 13 2 1 c1321 100 10 = true := by decide +kernel
theorem actual1321at110 : fitRange 13 2 1 c1321 110 10 = true := by decide +kernel
theorem actual1321at120 : fitRange 13 2 1 c1321 120 10 = true := by decide +kernel
theorem actual1321at130 : fitRange 13 2 1 c1321 130 10 = true := by decide +kernel
theorem actual1321at140 : fitRange 13 2 1 c1321 140 10 = true := by decide +kernel
theorem actual1321at150 : fitRange 13 2 1 c1321 150 10 = true := by decide +kernel
theorem actual1321at160 : fitRange 13 2 1 c1321 160 10 = true := by decide +kernel
theorem actual1321at170 : fitRange 13 2 1 c1321 170 10 = true := by decide +kernel
theorem actual1321at180 : fitRange 13 2 1 c1321 180 10 = true := by decide +kernel
theorem actual1321at190 : fitRange 13 2 1 c1321 190 10 = true := by decide +kernel
theorem actual1321at200 : fitRange 13 2 1 c1321 200 10 = true := by decide +kernel
theorem actual1321at210 : fitRange 13 2 1 c1321 210 10 = true := by decide +kernel
theorem actual1321at220 : fitRange 13 2 1 c1321 220 10 = true := by decide +kernel
theorem actual1321at230 : fitRange 13 2 1 c1321 230 10 = true := by decide +kernel
theorem actual1321at240 : fitRange 13 2 1 c1321 240 10 = true := by decide +kernel
theorem actual1321at250 : fitRange 13 2 1 c1321 250 10 = true := by decide +kernel
theorem actual1321at260 : fitRange 13 2 1 c1321 260 10 = true := by decide +kernel
theorem actual1321at270 : fitRange 13 2 1 c1321 270 10 = true := by decide +kernel
theorem actual1321at280 : fitRange 13 2 1 c1321 280 10 = true := by decide +kernel
theorem actual1321at290 : fitRange 13 2 1 c1321 290 10 = true := by decide +kernel
theorem actual1321at300 : fitRange 13 2 1 c1321 300 10 = true := by decide +kernel
theorem actual1321at310 : fitRange 13 2 1 c1321 310 10 = true := by decide +kernel
theorem actual1321at320 : fitRange 13 2 1 c1321 320 8 = true := by decide +kernel

theorem fitted1321 : Fitted 13 2 1 c1321 := by
  have h : central 13 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at0 actual1321at10) (fit_append (x:=10) (y:=10) actual1321at20 actual1321at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at40 actual1321at50) (fit_append (x:=10) (y:=10) actual1321at60 actual1321at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at80 actual1321at90) (fit_append (x:=10) (y:=10) actual1321at100 actual1321at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at120 actual1321at130) (fit_append (x:=10) (y:=10) actual1321at140 actual1321at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at160 actual1321at170) (fit_append (x:=10) (y:=10) actual1321at180 actual1321at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at200 actual1321at210) (fit_append (x:=10) (y:=10) actual1321at220 actual1321at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1321at240 actual1321at250) (fit_append (x:=10) (y:=10) actual1321at260 actual1321at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1321at280 actual1321at290) (fit_append (x:=10) (y:=18) actual1321at300 (fit_append (x:=10) (y:=8) actual1321at310 actual1321at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1321
