import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1303

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1303at0 : fitRange 13 0 3 c1303 0 10 = true := by decide +kernel
theorem actual1303at10 : fitRange 13 0 3 c1303 10 10 = true := by decide +kernel
theorem actual1303at20 : fitRange 13 0 3 c1303 20 10 = true := by decide +kernel
theorem actual1303at30 : fitRange 13 0 3 c1303 30 10 = true := by decide +kernel
theorem actual1303at40 : fitRange 13 0 3 c1303 40 10 = true := by decide +kernel
theorem actual1303at50 : fitRange 13 0 3 c1303 50 10 = true := by decide +kernel
theorem actual1303at60 : fitRange 13 0 3 c1303 60 10 = true := by decide +kernel
theorem actual1303at70 : fitRange 13 0 3 c1303 70 10 = true := by decide +kernel
theorem actual1303at80 : fitRange 13 0 3 c1303 80 10 = true := by decide +kernel
theorem actual1303at90 : fitRange 13 0 3 c1303 90 10 = true := by decide +kernel
theorem actual1303at100 : fitRange 13 0 3 c1303 100 10 = true := by decide +kernel
theorem actual1303at110 : fitRange 13 0 3 c1303 110 10 = true := by decide +kernel
theorem actual1303at120 : fitRange 13 0 3 c1303 120 10 = true := by decide +kernel
theorem actual1303at130 : fitRange 13 0 3 c1303 130 10 = true := by decide +kernel
theorem actual1303at140 : fitRange 13 0 3 c1303 140 10 = true := by decide +kernel
theorem actual1303at150 : fitRange 13 0 3 c1303 150 10 = true := by decide +kernel
theorem actual1303at160 : fitRange 13 0 3 c1303 160 10 = true := by decide +kernel
theorem actual1303at170 : fitRange 13 0 3 c1303 170 10 = true := by decide +kernel
theorem actual1303at180 : fitRange 13 0 3 c1303 180 10 = true := by decide +kernel
theorem actual1303at190 : fitRange 13 0 3 c1303 190 10 = true := by decide +kernel
theorem actual1303at200 : fitRange 13 0 3 c1303 200 10 = true := by decide +kernel
theorem actual1303at210 : fitRange 13 0 3 c1303 210 10 = true := by decide +kernel
theorem actual1303at220 : fitRange 13 0 3 c1303 220 10 = true := by decide +kernel
theorem actual1303at230 : fitRange 13 0 3 c1303 230 10 = true := by decide +kernel
theorem actual1303at240 : fitRange 13 0 3 c1303 240 10 = true := by decide +kernel
theorem actual1303at250 : fitRange 13 0 3 c1303 250 10 = true := by decide +kernel
theorem actual1303at260 : fitRange 13 0 3 c1303 260 10 = true := by decide +kernel
theorem actual1303at270 : fitRange 13 0 3 c1303 270 10 = true := by decide +kernel
theorem actual1303at280 : fitRange 13 0 3 c1303 280 10 = true := by decide +kernel
theorem actual1303at290 : fitRange 13 0 3 c1303 290 10 = true := by decide +kernel
theorem actual1303at300 : fitRange 13 0 3 c1303 300 10 = true := by decide +kernel
theorem actual1303at310 : fitRange 13 0 3 c1303 310 10 = true := by decide +kernel
theorem actual1303at320 : fitRange 13 0 3 c1303 320 8 = true := by decide +kernel

theorem fitted1303 : Fitted 13 0 3 c1303 := by
  have h : central 13 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at0 actual1303at10) (fit_append (x:=10) (y:=10) actual1303at20 actual1303at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at40 actual1303at50) (fit_append (x:=10) (y:=10) actual1303at60 actual1303at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at80 actual1303at90) (fit_append (x:=10) (y:=10) actual1303at100 actual1303at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at120 actual1303at130) (fit_append (x:=10) (y:=10) actual1303at140 actual1303at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at160 actual1303at170) (fit_append (x:=10) (y:=10) actual1303at180 actual1303at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at200 actual1303at210) (fit_append (x:=10) (y:=10) actual1303at220 actual1303at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1303at240 actual1303at250) (fit_append (x:=10) (y:=10) actual1303at260 actual1303at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1303at280 actual1303at290) (fit_append (x:=10) (y:=18) actual1303at300 (fit_append (x:=10) (y:=8) actual1303at310 actual1303at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1303
