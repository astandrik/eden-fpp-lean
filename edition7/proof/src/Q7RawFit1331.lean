import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1331

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1331at0 : fitRange 13 3 1 c1331 0 10 = true := by decide +kernel
theorem actual1331at10 : fitRange 13 3 1 c1331 10 10 = true := by decide +kernel
theorem actual1331at20 : fitRange 13 3 1 c1331 20 10 = true := by decide +kernel
theorem actual1331at30 : fitRange 13 3 1 c1331 30 10 = true := by decide +kernel
theorem actual1331at40 : fitRange 13 3 1 c1331 40 10 = true := by decide +kernel
theorem actual1331at50 : fitRange 13 3 1 c1331 50 10 = true := by decide +kernel
theorem actual1331at60 : fitRange 13 3 1 c1331 60 10 = true := by decide +kernel
theorem actual1331at70 : fitRange 13 3 1 c1331 70 10 = true := by decide +kernel
theorem actual1331at80 : fitRange 13 3 1 c1331 80 10 = true := by decide +kernel
theorem actual1331at90 : fitRange 13 3 1 c1331 90 10 = true := by decide +kernel
theorem actual1331at100 : fitRange 13 3 1 c1331 100 10 = true := by decide +kernel
theorem actual1331at110 : fitRange 13 3 1 c1331 110 10 = true := by decide +kernel
theorem actual1331at120 : fitRange 13 3 1 c1331 120 10 = true := by decide +kernel
theorem actual1331at130 : fitRange 13 3 1 c1331 130 10 = true := by decide +kernel
theorem actual1331at140 : fitRange 13 3 1 c1331 140 10 = true := by decide +kernel
theorem actual1331at150 : fitRange 13 3 1 c1331 150 10 = true := by decide +kernel
theorem actual1331at160 : fitRange 13 3 1 c1331 160 10 = true := by decide +kernel
theorem actual1331at170 : fitRange 13 3 1 c1331 170 10 = true := by decide +kernel
theorem actual1331at180 : fitRange 13 3 1 c1331 180 10 = true := by decide +kernel
theorem actual1331at190 : fitRange 13 3 1 c1331 190 10 = true := by decide +kernel
theorem actual1331at200 : fitRange 13 3 1 c1331 200 10 = true := by decide +kernel
theorem actual1331at210 : fitRange 13 3 1 c1331 210 10 = true := by decide +kernel
theorem actual1331at220 : fitRange 13 3 1 c1331 220 10 = true := by decide +kernel
theorem actual1331at230 : fitRange 13 3 1 c1331 230 10 = true := by decide +kernel
theorem actual1331at240 : fitRange 13 3 1 c1331 240 10 = true := by decide +kernel
theorem actual1331at250 : fitRange 13 3 1 c1331 250 10 = true := by decide +kernel
theorem actual1331at260 : fitRange 13 3 1 c1331 260 10 = true := by decide +kernel
theorem actual1331at270 : fitRange 13 3 1 c1331 270 10 = true := by decide +kernel
theorem actual1331at280 : fitRange 13 3 1 c1331 280 10 = true := by decide +kernel
theorem actual1331at290 : fitRange 13 3 1 c1331 290 10 = true := by decide +kernel
theorem actual1331at300 : fitRange 13 3 1 c1331 300 10 = true := by decide +kernel
theorem actual1331at310 : fitRange 13 3 1 c1331 310 10 = true := by decide +kernel
theorem actual1331at320 : fitRange 13 3 1 c1331 320 8 = true := by decide +kernel

theorem fitted1331 : Fitted 13 3 1 c1331 := by
  have h : central 13 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at0 actual1331at10) (fit_append (x:=10) (y:=10) actual1331at20 actual1331at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at40 actual1331at50) (fit_append (x:=10) (y:=10) actual1331at60 actual1331at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at80 actual1331at90) (fit_append (x:=10) (y:=10) actual1331at100 actual1331at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at120 actual1331at130) (fit_append (x:=10) (y:=10) actual1331at140 actual1331at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at160 actual1331at170) (fit_append (x:=10) (y:=10) actual1331at180 actual1331at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at200 actual1331at210) (fit_append (x:=10) (y:=10) actual1331at220 actual1331at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1331at240 actual1331at250) (fit_append (x:=10) (y:=10) actual1331at260 actual1331at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1331at280 actual1331at290) (fit_append (x:=10) (y:=18) actual1331at300 (fit_append (x:=10) (y:=8) actual1331at310 actual1331at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1331
