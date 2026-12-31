import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1311

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1311at0 : fitRange 13 1 1 c1311 0 10 = true := by decide +kernel
theorem actual1311at10 : fitRange 13 1 1 c1311 10 10 = true := by decide +kernel
theorem actual1311at20 : fitRange 13 1 1 c1311 20 10 = true := by decide +kernel
theorem actual1311at30 : fitRange 13 1 1 c1311 30 10 = true := by decide +kernel
theorem actual1311at40 : fitRange 13 1 1 c1311 40 10 = true := by decide +kernel
theorem actual1311at50 : fitRange 13 1 1 c1311 50 10 = true := by decide +kernel
theorem actual1311at60 : fitRange 13 1 1 c1311 60 10 = true := by decide +kernel
theorem actual1311at70 : fitRange 13 1 1 c1311 70 10 = true := by decide +kernel
theorem actual1311at80 : fitRange 13 1 1 c1311 80 10 = true := by decide +kernel
theorem actual1311at90 : fitRange 13 1 1 c1311 90 10 = true := by decide +kernel
theorem actual1311at100 : fitRange 13 1 1 c1311 100 10 = true := by decide +kernel
theorem actual1311at110 : fitRange 13 1 1 c1311 110 10 = true := by decide +kernel
theorem actual1311at120 : fitRange 13 1 1 c1311 120 10 = true := by decide +kernel
theorem actual1311at130 : fitRange 13 1 1 c1311 130 10 = true := by decide +kernel
theorem actual1311at140 : fitRange 13 1 1 c1311 140 10 = true := by decide +kernel
theorem actual1311at150 : fitRange 13 1 1 c1311 150 10 = true := by decide +kernel
theorem actual1311at160 : fitRange 13 1 1 c1311 160 10 = true := by decide +kernel
theorem actual1311at170 : fitRange 13 1 1 c1311 170 10 = true := by decide +kernel
theorem actual1311at180 : fitRange 13 1 1 c1311 180 10 = true := by decide +kernel
theorem actual1311at190 : fitRange 13 1 1 c1311 190 10 = true := by decide +kernel
theorem actual1311at200 : fitRange 13 1 1 c1311 200 10 = true := by decide +kernel
theorem actual1311at210 : fitRange 13 1 1 c1311 210 10 = true := by decide +kernel
theorem actual1311at220 : fitRange 13 1 1 c1311 220 10 = true := by decide +kernel
theorem actual1311at230 : fitRange 13 1 1 c1311 230 10 = true := by decide +kernel
theorem actual1311at240 : fitRange 13 1 1 c1311 240 10 = true := by decide +kernel
theorem actual1311at250 : fitRange 13 1 1 c1311 250 10 = true := by decide +kernel
theorem actual1311at260 : fitRange 13 1 1 c1311 260 10 = true := by decide +kernel
theorem actual1311at270 : fitRange 13 1 1 c1311 270 10 = true := by decide +kernel
theorem actual1311at280 : fitRange 13 1 1 c1311 280 10 = true := by decide +kernel
theorem actual1311at290 : fitRange 13 1 1 c1311 290 10 = true := by decide +kernel
theorem actual1311at300 : fitRange 13 1 1 c1311 300 10 = true := by decide +kernel
theorem actual1311at310 : fitRange 13 1 1 c1311 310 10 = true := by decide +kernel
theorem actual1311at320 : fitRange 13 1 1 c1311 320 8 = true := by decide +kernel

theorem fitted1311 : Fitted 13 1 1 c1311 := by
  have h : central 13 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at0 actual1311at10) (fit_append (x:=10) (y:=10) actual1311at20 actual1311at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at40 actual1311at50) (fit_append (x:=10) (y:=10) actual1311at60 actual1311at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at80 actual1311at90) (fit_append (x:=10) (y:=10) actual1311at100 actual1311at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at120 actual1311at130) (fit_append (x:=10) (y:=10) actual1311at140 actual1311at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at160 actual1311at170) (fit_append (x:=10) (y:=10) actual1311at180 actual1311at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at200 actual1311at210) (fit_append (x:=10) (y:=10) actual1311at220 actual1311at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1311at240 actual1311at250) (fit_append (x:=10) (y:=10) actual1311at260 actual1311at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1311at280 actual1311at290) (fit_append (x:=10) (y:=18) actual1311at300 (fit_append (x:=10) (y:=8) actual1311at310 actual1311at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1311
