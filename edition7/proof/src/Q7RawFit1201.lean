import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1201

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1201at0 : fitRange 12 0 1 c1201 0 10 = true := by decide +kernel
theorem actual1201at10 : fitRange 12 0 1 c1201 10 10 = true := by decide +kernel
theorem actual1201at20 : fitRange 12 0 1 c1201 20 10 = true := by decide +kernel
theorem actual1201at30 : fitRange 12 0 1 c1201 30 10 = true := by decide +kernel
theorem actual1201at40 : fitRange 12 0 1 c1201 40 10 = true := by decide +kernel
theorem actual1201at50 : fitRange 12 0 1 c1201 50 10 = true := by decide +kernel
theorem actual1201at60 : fitRange 12 0 1 c1201 60 10 = true := by decide +kernel
theorem actual1201at70 : fitRange 12 0 1 c1201 70 10 = true := by decide +kernel
theorem actual1201at80 : fitRange 12 0 1 c1201 80 10 = true := by decide +kernel
theorem actual1201at90 : fitRange 12 0 1 c1201 90 10 = true := by decide +kernel
theorem actual1201at100 : fitRange 12 0 1 c1201 100 10 = true := by decide +kernel
theorem actual1201at110 : fitRange 12 0 1 c1201 110 10 = true := by decide +kernel
theorem actual1201at120 : fitRange 12 0 1 c1201 120 10 = true := by decide +kernel
theorem actual1201at130 : fitRange 12 0 1 c1201 130 10 = true := by decide +kernel
theorem actual1201at140 : fitRange 12 0 1 c1201 140 10 = true := by decide +kernel
theorem actual1201at150 : fitRange 12 0 1 c1201 150 10 = true := by decide +kernel
theorem actual1201at160 : fitRange 12 0 1 c1201 160 10 = true := by decide +kernel
theorem actual1201at170 : fitRange 12 0 1 c1201 170 10 = true := by decide +kernel
theorem actual1201at180 : fitRange 12 0 1 c1201 180 10 = true := by decide +kernel
theorem actual1201at190 : fitRange 12 0 1 c1201 190 10 = true := by decide +kernel
theorem actual1201at200 : fitRange 12 0 1 c1201 200 10 = true := by decide +kernel
theorem actual1201at210 : fitRange 12 0 1 c1201 210 10 = true := by decide +kernel
theorem actual1201at220 : fitRange 12 0 1 c1201 220 10 = true := by decide +kernel
theorem actual1201at230 : fitRange 12 0 1 c1201 230 10 = true := by decide +kernel
theorem actual1201at240 : fitRange 12 0 1 c1201 240 10 = true := by decide +kernel
theorem actual1201at250 : fitRange 12 0 1 c1201 250 10 = true := by decide +kernel
theorem actual1201at260 : fitRange 12 0 1 c1201 260 10 = true := by decide +kernel
theorem actual1201at270 : fitRange 12 0 1 c1201 270 10 = true := by decide +kernel
theorem actual1201at280 : fitRange 12 0 1 c1201 280 10 = true := by decide +kernel
theorem actual1201at290 : fitRange 12 0 1 c1201 290 10 = true := by decide +kernel
theorem actual1201at300 : fitRange 12 0 1 c1201 300 10 = true := by decide +kernel
theorem actual1201at310 : fitRange 12 0 1 c1201 310 10 = true := by decide +kernel
theorem actual1201at320 : fitRange 12 0 1 c1201 320 4 = true := by decide +kernel

theorem fitted1201 : Fitted 12 0 1 c1201 := by
  have h : central 12 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at0 actual1201at10) (fit_append (x:=10) (y:=10) actual1201at20 actual1201at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at40 actual1201at50) (fit_append (x:=10) (y:=10) actual1201at60 actual1201at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at80 actual1201at90) (fit_append (x:=10) (y:=10) actual1201at100 actual1201at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at120 actual1201at130) (fit_append (x:=10) (y:=10) actual1201at140 actual1201at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at160 actual1201at170) (fit_append (x:=10) (y:=10) actual1201at180 actual1201at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at200 actual1201at210) (fit_append (x:=10) (y:=10) actual1201at220 actual1201at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1201at240 actual1201at250) (fit_append (x:=10) (y:=10) actual1201at260 actual1201at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1201at280 actual1201at290) (fit_append (x:=10) (y:=14) actual1201at300 (fit_append (x:=10) (y:=4) actual1201at310 actual1201at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1201
