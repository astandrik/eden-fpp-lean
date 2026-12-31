import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1222

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1222at0 : fitRange 12 2 2 c1222 0 10 = true := by decide +kernel
theorem actual1222at10 : fitRange 12 2 2 c1222 10 10 = true := by decide +kernel
theorem actual1222at20 : fitRange 12 2 2 c1222 20 10 = true := by decide +kernel
theorem actual1222at30 : fitRange 12 2 2 c1222 30 10 = true := by decide +kernel
theorem actual1222at40 : fitRange 12 2 2 c1222 40 10 = true := by decide +kernel
theorem actual1222at50 : fitRange 12 2 2 c1222 50 10 = true := by decide +kernel
theorem actual1222at60 : fitRange 12 2 2 c1222 60 10 = true := by decide +kernel
theorem actual1222at70 : fitRange 12 2 2 c1222 70 10 = true := by decide +kernel
theorem actual1222at80 : fitRange 12 2 2 c1222 80 10 = true := by decide +kernel
theorem actual1222at90 : fitRange 12 2 2 c1222 90 10 = true := by decide +kernel
theorem actual1222at100 : fitRange 12 2 2 c1222 100 10 = true := by decide +kernel
theorem actual1222at110 : fitRange 12 2 2 c1222 110 10 = true := by decide +kernel
theorem actual1222at120 : fitRange 12 2 2 c1222 120 10 = true := by decide +kernel
theorem actual1222at130 : fitRange 12 2 2 c1222 130 10 = true := by decide +kernel
theorem actual1222at140 : fitRange 12 2 2 c1222 140 10 = true := by decide +kernel
theorem actual1222at150 : fitRange 12 2 2 c1222 150 10 = true := by decide +kernel
theorem actual1222at160 : fitRange 12 2 2 c1222 160 10 = true := by decide +kernel
theorem actual1222at170 : fitRange 12 2 2 c1222 170 10 = true := by decide +kernel
theorem actual1222at180 : fitRange 12 2 2 c1222 180 10 = true := by decide +kernel
theorem actual1222at190 : fitRange 12 2 2 c1222 190 10 = true := by decide +kernel
theorem actual1222at200 : fitRange 12 2 2 c1222 200 10 = true := by decide +kernel
theorem actual1222at210 : fitRange 12 2 2 c1222 210 10 = true := by decide +kernel
theorem actual1222at220 : fitRange 12 2 2 c1222 220 10 = true := by decide +kernel
theorem actual1222at230 : fitRange 12 2 2 c1222 230 10 = true := by decide +kernel
theorem actual1222at240 : fitRange 12 2 2 c1222 240 10 = true := by decide +kernel
theorem actual1222at250 : fitRange 12 2 2 c1222 250 10 = true := by decide +kernel
theorem actual1222at260 : fitRange 12 2 2 c1222 260 10 = true := by decide +kernel
theorem actual1222at270 : fitRange 12 2 2 c1222 270 10 = true := by decide +kernel
theorem actual1222at280 : fitRange 12 2 2 c1222 280 10 = true := by decide +kernel
theorem actual1222at290 : fitRange 12 2 2 c1222 290 10 = true := by decide +kernel
theorem actual1222at300 : fitRange 12 2 2 c1222 300 10 = true := by decide +kernel
theorem actual1222at310 : fitRange 12 2 2 c1222 310 10 = true := by decide +kernel
theorem actual1222at320 : fitRange 12 2 2 c1222 320 4 = true := by decide +kernel

theorem fitted1222 : Fitted 12 2 2 c1222 := by
  have h : central 12 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at0 actual1222at10) (fit_append (x:=10) (y:=10) actual1222at20 actual1222at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at40 actual1222at50) (fit_append (x:=10) (y:=10) actual1222at60 actual1222at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at80 actual1222at90) (fit_append (x:=10) (y:=10) actual1222at100 actual1222at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at120 actual1222at130) (fit_append (x:=10) (y:=10) actual1222at140 actual1222at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at160 actual1222at170) (fit_append (x:=10) (y:=10) actual1222at180 actual1222at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at200 actual1222at210) (fit_append (x:=10) (y:=10) actual1222at220 actual1222at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1222at240 actual1222at250) (fit_append (x:=10) (y:=10) actual1222at260 actual1222at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1222at280 actual1222at290) (fit_append (x:=10) (y:=14) actual1222at300 (fit_append (x:=10) (y:=4) actual1222at310 actual1222at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1222
