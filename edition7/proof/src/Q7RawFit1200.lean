import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1200

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1200at0 : fitRange 12 0 0 c1200 0 10 = true := by decide +kernel
theorem actual1200at10 : fitRange 12 0 0 c1200 10 10 = true := by decide +kernel
theorem actual1200at20 : fitRange 12 0 0 c1200 20 10 = true := by decide +kernel
theorem actual1200at30 : fitRange 12 0 0 c1200 30 10 = true := by decide +kernel
theorem actual1200at40 : fitRange 12 0 0 c1200 40 10 = true := by decide +kernel
theorem actual1200at50 : fitRange 12 0 0 c1200 50 10 = true := by decide +kernel
theorem actual1200at60 : fitRange 12 0 0 c1200 60 10 = true := by decide +kernel
theorem actual1200at70 : fitRange 12 0 0 c1200 70 10 = true := by decide +kernel
theorem actual1200at80 : fitRange 12 0 0 c1200 80 10 = true := by decide +kernel
theorem actual1200at90 : fitRange 12 0 0 c1200 90 10 = true := by decide +kernel
theorem actual1200at100 : fitRange 12 0 0 c1200 100 10 = true := by decide +kernel
theorem actual1200at110 : fitRange 12 0 0 c1200 110 10 = true := by decide +kernel
theorem actual1200at120 : fitRange 12 0 0 c1200 120 10 = true := by decide +kernel
theorem actual1200at130 : fitRange 12 0 0 c1200 130 10 = true := by decide +kernel
theorem actual1200at140 : fitRange 12 0 0 c1200 140 10 = true := by decide +kernel
theorem actual1200at150 : fitRange 12 0 0 c1200 150 10 = true := by decide +kernel
theorem actual1200at160 : fitRange 12 0 0 c1200 160 10 = true := by decide +kernel
theorem actual1200at170 : fitRange 12 0 0 c1200 170 10 = true := by decide +kernel
theorem actual1200at180 : fitRange 12 0 0 c1200 180 10 = true := by decide +kernel
theorem actual1200at190 : fitRange 12 0 0 c1200 190 10 = true := by decide +kernel
theorem actual1200at200 : fitRange 12 0 0 c1200 200 10 = true := by decide +kernel
theorem actual1200at210 : fitRange 12 0 0 c1200 210 10 = true := by decide +kernel
theorem actual1200at220 : fitRange 12 0 0 c1200 220 10 = true := by decide +kernel
theorem actual1200at230 : fitRange 12 0 0 c1200 230 10 = true := by decide +kernel
theorem actual1200at240 : fitRange 12 0 0 c1200 240 10 = true := by decide +kernel
theorem actual1200at250 : fitRange 12 0 0 c1200 250 10 = true := by decide +kernel
theorem actual1200at260 : fitRange 12 0 0 c1200 260 10 = true := by decide +kernel
theorem actual1200at270 : fitRange 12 0 0 c1200 270 10 = true := by decide +kernel
theorem actual1200at280 : fitRange 12 0 0 c1200 280 10 = true := by decide +kernel
theorem actual1200at290 : fitRange 12 0 0 c1200 290 10 = true := by decide +kernel
theorem actual1200at300 : fitRange 12 0 0 c1200 300 10 = true := by decide +kernel
theorem actual1200at310 : fitRange 12 0 0 c1200 310 10 = true := by decide +kernel
theorem actual1200at320 : fitRange 12 0 0 c1200 320 4 = true := by decide +kernel

theorem fitted1200 : Fitted 12 0 0 c1200 := by
  have h : central 12 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at0 actual1200at10) (fit_append (x:=10) (y:=10) actual1200at20 actual1200at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at40 actual1200at50) (fit_append (x:=10) (y:=10) actual1200at60 actual1200at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at80 actual1200at90) (fit_append (x:=10) (y:=10) actual1200at100 actual1200at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at120 actual1200at130) (fit_append (x:=10) (y:=10) actual1200at140 actual1200at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at160 actual1200at170) (fit_append (x:=10) (y:=10) actual1200at180 actual1200at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at200 actual1200at210) (fit_append (x:=10) (y:=10) actual1200at220 actual1200at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1200at240 actual1200at250) (fit_append (x:=10) (y:=10) actual1200at260 actual1200at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1200at280 actual1200at290) (fit_append (x:=10) (y:=14) actual1200at300 (fit_append (x:=10) (y:=4) actual1200at310 actual1200at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1200
