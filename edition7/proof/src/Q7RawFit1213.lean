import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1213

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1213at0 : fitRange 12 1 3 c1213 0 10 = true := by decide +kernel
theorem actual1213at10 : fitRange 12 1 3 c1213 10 10 = true := by decide +kernel
theorem actual1213at20 : fitRange 12 1 3 c1213 20 10 = true := by decide +kernel
theorem actual1213at30 : fitRange 12 1 3 c1213 30 10 = true := by decide +kernel
theorem actual1213at40 : fitRange 12 1 3 c1213 40 10 = true := by decide +kernel
theorem actual1213at50 : fitRange 12 1 3 c1213 50 10 = true := by decide +kernel
theorem actual1213at60 : fitRange 12 1 3 c1213 60 10 = true := by decide +kernel
theorem actual1213at70 : fitRange 12 1 3 c1213 70 10 = true := by decide +kernel
theorem actual1213at80 : fitRange 12 1 3 c1213 80 10 = true := by decide +kernel
theorem actual1213at90 : fitRange 12 1 3 c1213 90 10 = true := by decide +kernel
theorem actual1213at100 : fitRange 12 1 3 c1213 100 10 = true := by decide +kernel
theorem actual1213at110 : fitRange 12 1 3 c1213 110 10 = true := by decide +kernel
theorem actual1213at120 : fitRange 12 1 3 c1213 120 10 = true := by decide +kernel
theorem actual1213at130 : fitRange 12 1 3 c1213 130 10 = true := by decide +kernel
theorem actual1213at140 : fitRange 12 1 3 c1213 140 10 = true := by decide +kernel
theorem actual1213at150 : fitRange 12 1 3 c1213 150 10 = true := by decide +kernel
theorem actual1213at160 : fitRange 12 1 3 c1213 160 10 = true := by decide +kernel
theorem actual1213at170 : fitRange 12 1 3 c1213 170 10 = true := by decide +kernel
theorem actual1213at180 : fitRange 12 1 3 c1213 180 10 = true := by decide +kernel
theorem actual1213at190 : fitRange 12 1 3 c1213 190 10 = true := by decide +kernel
theorem actual1213at200 : fitRange 12 1 3 c1213 200 10 = true := by decide +kernel
theorem actual1213at210 : fitRange 12 1 3 c1213 210 10 = true := by decide +kernel
theorem actual1213at220 : fitRange 12 1 3 c1213 220 10 = true := by decide +kernel
theorem actual1213at230 : fitRange 12 1 3 c1213 230 10 = true := by decide +kernel
theorem actual1213at240 : fitRange 12 1 3 c1213 240 10 = true := by decide +kernel
theorem actual1213at250 : fitRange 12 1 3 c1213 250 10 = true := by decide +kernel
theorem actual1213at260 : fitRange 12 1 3 c1213 260 10 = true := by decide +kernel
theorem actual1213at270 : fitRange 12 1 3 c1213 270 10 = true := by decide +kernel
theorem actual1213at280 : fitRange 12 1 3 c1213 280 10 = true := by decide +kernel
theorem actual1213at290 : fitRange 12 1 3 c1213 290 10 = true := by decide +kernel
theorem actual1213at300 : fitRange 12 1 3 c1213 300 10 = true := by decide +kernel
theorem actual1213at310 : fitRange 12 1 3 c1213 310 10 = true := by decide +kernel
theorem actual1213at320 : fitRange 12 1 3 c1213 320 4 = true := by decide +kernel

theorem fitted1213 : Fitted 12 1 3 c1213 := by
  have h : central 12 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at0 actual1213at10) (fit_append (x:=10) (y:=10) actual1213at20 actual1213at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at40 actual1213at50) (fit_append (x:=10) (y:=10) actual1213at60 actual1213at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at80 actual1213at90) (fit_append (x:=10) (y:=10) actual1213at100 actual1213at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at120 actual1213at130) (fit_append (x:=10) (y:=10) actual1213at140 actual1213at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at160 actual1213at170) (fit_append (x:=10) (y:=10) actual1213at180 actual1213at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at200 actual1213at210) (fit_append (x:=10) (y:=10) actual1213at220 actual1213at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1213at240 actual1213at250) (fit_append (x:=10) (y:=10) actual1213at260 actual1213at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1213at280 actual1213at290) (fit_append (x:=10) (y:=14) actual1213at300 (fit_append (x:=10) (y:=4) actual1213at310 actual1213at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1213
