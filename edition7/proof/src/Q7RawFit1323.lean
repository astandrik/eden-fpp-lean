import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1323

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1323at0 : fitRange 13 2 3 c1323 0 10 = true := by decide +kernel
theorem actual1323at10 : fitRange 13 2 3 c1323 10 10 = true := by decide +kernel
theorem actual1323at20 : fitRange 13 2 3 c1323 20 10 = true := by decide +kernel
theorem actual1323at30 : fitRange 13 2 3 c1323 30 10 = true := by decide +kernel
theorem actual1323at40 : fitRange 13 2 3 c1323 40 10 = true := by decide +kernel
theorem actual1323at50 : fitRange 13 2 3 c1323 50 10 = true := by decide +kernel
theorem actual1323at60 : fitRange 13 2 3 c1323 60 10 = true := by decide +kernel
theorem actual1323at70 : fitRange 13 2 3 c1323 70 10 = true := by decide +kernel
theorem actual1323at80 : fitRange 13 2 3 c1323 80 10 = true := by decide +kernel
theorem actual1323at90 : fitRange 13 2 3 c1323 90 10 = true := by decide +kernel
theorem actual1323at100 : fitRange 13 2 3 c1323 100 10 = true := by decide +kernel
theorem actual1323at110 : fitRange 13 2 3 c1323 110 10 = true := by decide +kernel
theorem actual1323at120 : fitRange 13 2 3 c1323 120 10 = true := by decide +kernel
theorem actual1323at130 : fitRange 13 2 3 c1323 130 10 = true := by decide +kernel
theorem actual1323at140 : fitRange 13 2 3 c1323 140 10 = true := by decide +kernel
theorem actual1323at150 : fitRange 13 2 3 c1323 150 10 = true := by decide +kernel
theorem actual1323at160 : fitRange 13 2 3 c1323 160 10 = true := by decide +kernel
theorem actual1323at170 : fitRange 13 2 3 c1323 170 10 = true := by decide +kernel
theorem actual1323at180 : fitRange 13 2 3 c1323 180 10 = true := by decide +kernel
theorem actual1323at190 : fitRange 13 2 3 c1323 190 10 = true := by decide +kernel
theorem actual1323at200 : fitRange 13 2 3 c1323 200 10 = true := by decide +kernel
theorem actual1323at210 : fitRange 13 2 3 c1323 210 10 = true := by decide +kernel
theorem actual1323at220 : fitRange 13 2 3 c1323 220 10 = true := by decide +kernel
theorem actual1323at230 : fitRange 13 2 3 c1323 230 10 = true := by decide +kernel
theorem actual1323at240 : fitRange 13 2 3 c1323 240 10 = true := by decide +kernel
theorem actual1323at250 : fitRange 13 2 3 c1323 250 10 = true := by decide +kernel
theorem actual1323at260 : fitRange 13 2 3 c1323 260 10 = true := by decide +kernel
theorem actual1323at270 : fitRange 13 2 3 c1323 270 10 = true := by decide +kernel
theorem actual1323at280 : fitRange 13 2 3 c1323 280 10 = true := by decide +kernel
theorem actual1323at290 : fitRange 13 2 3 c1323 290 10 = true := by decide +kernel
theorem actual1323at300 : fitRange 13 2 3 c1323 300 10 = true := by decide +kernel
theorem actual1323at310 : fitRange 13 2 3 c1323 310 10 = true := by decide +kernel
theorem actual1323at320 : fitRange 13 2 3 c1323 320 8 = true := by decide +kernel

theorem fitted1323 : Fitted 13 2 3 c1323 := by
  have h : central 13 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at0 actual1323at10) (fit_append (x:=10) (y:=10) actual1323at20 actual1323at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at40 actual1323at50) (fit_append (x:=10) (y:=10) actual1323at60 actual1323at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at80 actual1323at90) (fit_append (x:=10) (y:=10) actual1323at100 actual1323at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at120 actual1323at130) (fit_append (x:=10) (y:=10) actual1323at140 actual1323at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at160 actual1323at170) (fit_append (x:=10) (y:=10) actual1323at180 actual1323at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at200 actual1323at210) (fit_append (x:=10) (y:=10) actual1323at220 actual1323at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1323at240 actual1323at250) (fit_append (x:=10) (y:=10) actual1323at260 actual1323at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1323at280 actual1323at290) (fit_append (x:=10) (y:=18) actual1323at300 (fit_append (x:=10) (y:=8) actual1323at310 actual1323at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1323
