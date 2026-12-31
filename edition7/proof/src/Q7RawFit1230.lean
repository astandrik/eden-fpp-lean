import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1230

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1230at0 : fitRange 12 3 0 c1230 0 10 = true := by decide +kernel
theorem actual1230at10 : fitRange 12 3 0 c1230 10 10 = true := by decide +kernel
theorem actual1230at20 : fitRange 12 3 0 c1230 20 10 = true := by decide +kernel
theorem actual1230at30 : fitRange 12 3 0 c1230 30 10 = true := by decide +kernel
theorem actual1230at40 : fitRange 12 3 0 c1230 40 10 = true := by decide +kernel
theorem actual1230at50 : fitRange 12 3 0 c1230 50 10 = true := by decide +kernel
theorem actual1230at60 : fitRange 12 3 0 c1230 60 10 = true := by decide +kernel
theorem actual1230at70 : fitRange 12 3 0 c1230 70 10 = true := by decide +kernel
theorem actual1230at80 : fitRange 12 3 0 c1230 80 10 = true := by decide +kernel
theorem actual1230at90 : fitRange 12 3 0 c1230 90 10 = true := by decide +kernel
theorem actual1230at100 : fitRange 12 3 0 c1230 100 10 = true := by decide +kernel
theorem actual1230at110 : fitRange 12 3 0 c1230 110 10 = true := by decide +kernel
theorem actual1230at120 : fitRange 12 3 0 c1230 120 10 = true := by decide +kernel
theorem actual1230at130 : fitRange 12 3 0 c1230 130 10 = true := by decide +kernel
theorem actual1230at140 : fitRange 12 3 0 c1230 140 10 = true := by decide +kernel
theorem actual1230at150 : fitRange 12 3 0 c1230 150 10 = true := by decide +kernel
theorem actual1230at160 : fitRange 12 3 0 c1230 160 10 = true := by decide +kernel
theorem actual1230at170 : fitRange 12 3 0 c1230 170 10 = true := by decide +kernel
theorem actual1230at180 : fitRange 12 3 0 c1230 180 10 = true := by decide +kernel
theorem actual1230at190 : fitRange 12 3 0 c1230 190 10 = true := by decide +kernel
theorem actual1230at200 : fitRange 12 3 0 c1230 200 10 = true := by decide +kernel
theorem actual1230at210 : fitRange 12 3 0 c1230 210 10 = true := by decide +kernel
theorem actual1230at220 : fitRange 12 3 0 c1230 220 10 = true := by decide +kernel
theorem actual1230at230 : fitRange 12 3 0 c1230 230 10 = true := by decide +kernel
theorem actual1230at240 : fitRange 12 3 0 c1230 240 10 = true := by decide +kernel
theorem actual1230at250 : fitRange 12 3 0 c1230 250 10 = true := by decide +kernel
theorem actual1230at260 : fitRange 12 3 0 c1230 260 10 = true := by decide +kernel
theorem actual1230at270 : fitRange 12 3 0 c1230 270 10 = true := by decide +kernel
theorem actual1230at280 : fitRange 12 3 0 c1230 280 10 = true := by decide +kernel
theorem actual1230at290 : fitRange 12 3 0 c1230 290 10 = true := by decide +kernel
theorem actual1230at300 : fitRange 12 3 0 c1230 300 10 = true := by decide +kernel
theorem actual1230at310 : fitRange 12 3 0 c1230 310 10 = true := by decide +kernel
theorem actual1230at320 : fitRange 12 3 0 c1230 320 4 = true := by decide +kernel

theorem fitted1230 : Fitted 12 3 0 c1230 := by
  have h : central 12 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at0 actual1230at10) (fit_append (x:=10) (y:=10) actual1230at20 actual1230at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at40 actual1230at50) (fit_append (x:=10) (y:=10) actual1230at60 actual1230at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at80 actual1230at90) (fit_append (x:=10) (y:=10) actual1230at100 actual1230at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at120 actual1230at130) (fit_append (x:=10) (y:=10) actual1230at140 actual1230at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at160 actual1230at170) (fit_append (x:=10) (y:=10) actual1230at180 actual1230at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at200 actual1230at210) (fit_append (x:=10) (y:=10) actual1230at220 actual1230at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1230at240 actual1230at250) (fit_append (x:=10) (y:=10) actual1230at260 actual1230at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1230at280 actual1230at290) (fit_append (x:=10) (y:=14) actual1230at300 (fit_append (x:=10) (y:=4) actual1230at310 actual1230at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1230
