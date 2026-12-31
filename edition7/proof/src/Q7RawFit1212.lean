import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1212

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1212at0 : fitRange 12 1 2 c1212 0 10 = true := by decide +kernel
theorem actual1212at10 : fitRange 12 1 2 c1212 10 10 = true := by decide +kernel
theorem actual1212at20 : fitRange 12 1 2 c1212 20 10 = true := by decide +kernel
theorem actual1212at30 : fitRange 12 1 2 c1212 30 10 = true := by decide +kernel
theorem actual1212at40 : fitRange 12 1 2 c1212 40 10 = true := by decide +kernel
theorem actual1212at50 : fitRange 12 1 2 c1212 50 10 = true := by decide +kernel
theorem actual1212at60 : fitRange 12 1 2 c1212 60 10 = true := by decide +kernel
theorem actual1212at70 : fitRange 12 1 2 c1212 70 10 = true := by decide +kernel
theorem actual1212at80 : fitRange 12 1 2 c1212 80 10 = true := by decide +kernel
theorem actual1212at90 : fitRange 12 1 2 c1212 90 10 = true := by decide +kernel
theorem actual1212at100 : fitRange 12 1 2 c1212 100 10 = true := by decide +kernel
theorem actual1212at110 : fitRange 12 1 2 c1212 110 10 = true := by decide +kernel
theorem actual1212at120 : fitRange 12 1 2 c1212 120 10 = true := by decide +kernel
theorem actual1212at130 : fitRange 12 1 2 c1212 130 10 = true := by decide +kernel
theorem actual1212at140 : fitRange 12 1 2 c1212 140 10 = true := by decide +kernel
theorem actual1212at150 : fitRange 12 1 2 c1212 150 10 = true := by decide +kernel
theorem actual1212at160 : fitRange 12 1 2 c1212 160 10 = true := by decide +kernel
theorem actual1212at170 : fitRange 12 1 2 c1212 170 10 = true := by decide +kernel
theorem actual1212at180 : fitRange 12 1 2 c1212 180 10 = true := by decide +kernel
theorem actual1212at190 : fitRange 12 1 2 c1212 190 10 = true := by decide +kernel
theorem actual1212at200 : fitRange 12 1 2 c1212 200 10 = true := by decide +kernel
theorem actual1212at210 : fitRange 12 1 2 c1212 210 10 = true := by decide +kernel
theorem actual1212at220 : fitRange 12 1 2 c1212 220 10 = true := by decide +kernel
theorem actual1212at230 : fitRange 12 1 2 c1212 230 10 = true := by decide +kernel
theorem actual1212at240 : fitRange 12 1 2 c1212 240 10 = true := by decide +kernel
theorem actual1212at250 : fitRange 12 1 2 c1212 250 10 = true := by decide +kernel
theorem actual1212at260 : fitRange 12 1 2 c1212 260 10 = true := by decide +kernel
theorem actual1212at270 : fitRange 12 1 2 c1212 270 10 = true := by decide +kernel
theorem actual1212at280 : fitRange 12 1 2 c1212 280 10 = true := by decide +kernel
theorem actual1212at290 : fitRange 12 1 2 c1212 290 10 = true := by decide +kernel
theorem actual1212at300 : fitRange 12 1 2 c1212 300 10 = true := by decide +kernel
theorem actual1212at310 : fitRange 12 1 2 c1212 310 10 = true := by decide +kernel
theorem actual1212at320 : fitRange 12 1 2 c1212 320 4 = true := by decide +kernel

theorem fitted1212 : Fitted 12 1 2 c1212 := by
  have h : central 12 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at0 actual1212at10) (fit_append (x:=10) (y:=10) actual1212at20 actual1212at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at40 actual1212at50) (fit_append (x:=10) (y:=10) actual1212at60 actual1212at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at80 actual1212at90) (fit_append (x:=10) (y:=10) actual1212at100 actual1212at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at120 actual1212at130) (fit_append (x:=10) (y:=10) actual1212at140 actual1212at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at160 actual1212at170) (fit_append (x:=10) (y:=10) actual1212at180 actual1212at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at200 actual1212at210) (fit_append (x:=10) (y:=10) actual1212at220 actual1212at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1212at240 actual1212at250) (fit_append (x:=10) (y:=10) actual1212at260 actual1212at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1212at280 actual1212at290) (fit_append (x:=10) (y:=14) actual1212at300 (fit_append (x:=10) (y:=4) actual1212at310 actual1212at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1212
