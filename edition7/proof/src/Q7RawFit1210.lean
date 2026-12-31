import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1210

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1210at0 : fitRange 12 1 0 c1210 0 10 = true := by decide +kernel
theorem actual1210at10 : fitRange 12 1 0 c1210 10 10 = true := by decide +kernel
theorem actual1210at20 : fitRange 12 1 0 c1210 20 10 = true := by decide +kernel
theorem actual1210at30 : fitRange 12 1 0 c1210 30 10 = true := by decide +kernel
theorem actual1210at40 : fitRange 12 1 0 c1210 40 10 = true := by decide +kernel
theorem actual1210at50 : fitRange 12 1 0 c1210 50 10 = true := by decide +kernel
theorem actual1210at60 : fitRange 12 1 0 c1210 60 10 = true := by decide +kernel
theorem actual1210at70 : fitRange 12 1 0 c1210 70 10 = true := by decide +kernel
theorem actual1210at80 : fitRange 12 1 0 c1210 80 10 = true := by decide +kernel
theorem actual1210at90 : fitRange 12 1 0 c1210 90 10 = true := by decide +kernel
theorem actual1210at100 : fitRange 12 1 0 c1210 100 10 = true := by decide +kernel
theorem actual1210at110 : fitRange 12 1 0 c1210 110 10 = true := by decide +kernel
theorem actual1210at120 : fitRange 12 1 0 c1210 120 10 = true := by decide +kernel
theorem actual1210at130 : fitRange 12 1 0 c1210 130 10 = true := by decide +kernel
theorem actual1210at140 : fitRange 12 1 0 c1210 140 10 = true := by decide +kernel
theorem actual1210at150 : fitRange 12 1 0 c1210 150 10 = true := by decide +kernel
theorem actual1210at160 : fitRange 12 1 0 c1210 160 10 = true := by decide +kernel
theorem actual1210at170 : fitRange 12 1 0 c1210 170 10 = true := by decide +kernel
theorem actual1210at180 : fitRange 12 1 0 c1210 180 10 = true := by decide +kernel
theorem actual1210at190 : fitRange 12 1 0 c1210 190 10 = true := by decide +kernel
theorem actual1210at200 : fitRange 12 1 0 c1210 200 10 = true := by decide +kernel
theorem actual1210at210 : fitRange 12 1 0 c1210 210 10 = true := by decide +kernel
theorem actual1210at220 : fitRange 12 1 0 c1210 220 10 = true := by decide +kernel
theorem actual1210at230 : fitRange 12 1 0 c1210 230 10 = true := by decide +kernel
theorem actual1210at240 : fitRange 12 1 0 c1210 240 10 = true := by decide +kernel
theorem actual1210at250 : fitRange 12 1 0 c1210 250 10 = true := by decide +kernel
theorem actual1210at260 : fitRange 12 1 0 c1210 260 10 = true := by decide +kernel
theorem actual1210at270 : fitRange 12 1 0 c1210 270 10 = true := by decide +kernel
theorem actual1210at280 : fitRange 12 1 0 c1210 280 10 = true := by decide +kernel
theorem actual1210at290 : fitRange 12 1 0 c1210 290 10 = true := by decide +kernel
theorem actual1210at300 : fitRange 12 1 0 c1210 300 10 = true := by decide +kernel
theorem actual1210at310 : fitRange 12 1 0 c1210 310 10 = true := by decide +kernel
theorem actual1210at320 : fitRange 12 1 0 c1210 320 4 = true := by decide +kernel

theorem fitted1210 : Fitted 12 1 0 c1210 := by
  have h : central 12 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at0 actual1210at10) (fit_append (x:=10) (y:=10) actual1210at20 actual1210at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at40 actual1210at50) (fit_append (x:=10) (y:=10) actual1210at60 actual1210at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at80 actual1210at90) (fit_append (x:=10) (y:=10) actual1210at100 actual1210at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at120 actual1210at130) (fit_append (x:=10) (y:=10) actual1210at140 actual1210at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at160 actual1210at170) (fit_append (x:=10) (y:=10) actual1210at180 actual1210at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at200 actual1210at210) (fit_append (x:=10) (y:=10) actual1210at220 actual1210at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1210at240 actual1210at250) (fit_append (x:=10) (y:=10) actual1210at260 actual1210at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1210at280 actual1210at290) (fit_append (x:=10) (y:=14) actual1210at300 (fit_append (x:=10) (y:=4) actual1210at310 actual1210at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1210
