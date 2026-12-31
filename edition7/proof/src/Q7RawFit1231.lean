import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1231

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1231at0 : fitRange 12 3 1 c1231 0 10 = true := by decide +kernel
theorem actual1231at10 : fitRange 12 3 1 c1231 10 10 = true := by decide +kernel
theorem actual1231at20 : fitRange 12 3 1 c1231 20 10 = true := by decide +kernel
theorem actual1231at30 : fitRange 12 3 1 c1231 30 10 = true := by decide +kernel
theorem actual1231at40 : fitRange 12 3 1 c1231 40 10 = true := by decide +kernel
theorem actual1231at50 : fitRange 12 3 1 c1231 50 10 = true := by decide +kernel
theorem actual1231at60 : fitRange 12 3 1 c1231 60 10 = true := by decide +kernel
theorem actual1231at70 : fitRange 12 3 1 c1231 70 10 = true := by decide +kernel
theorem actual1231at80 : fitRange 12 3 1 c1231 80 10 = true := by decide +kernel
theorem actual1231at90 : fitRange 12 3 1 c1231 90 10 = true := by decide +kernel
theorem actual1231at100 : fitRange 12 3 1 c1231 100 10 = true := by decide +kernel
theorem actual1231at110 : fitRange 12 3 1 c1231 110 10 = true := by decide +kernel
theorem actual1231at120 : fitRange 12 3 1 c1231 120 10 = true := by decide +kernel
theorem actual1231at130 : fitRange 12 3 1 c1231 130 10 = true := by decide +kernel
theorem actual1231at140 : fitRange 12 3 1 c1231 140 10 = true := by decide +kernel
theorem actual1231at150 : fitRange 12 3 1 c1231 150 10 = true := by decide +kernel
theorem actual1231at160 : fitRange 12 3 1 c1231 160 10 = true := by decide +kernel
theorem actual1231at170 : fitRange 12 3 1 c1231 170 10 = true := by decide +kernel
theorem actual1231at180 : fitRange 12 3 1 c1231 180 10 = true := by decide +kernel
theorem actual1231at190 : fitRange 12 3 1 c1231 190 10 = true := by decide +kernel
theorem actual1231at200 : fitRange 12 3 1 c1231 200 10 = true := by decide +kernel
theorem actual1231at210 : fitRange 12 3 1 c1231 210 10 = true := by decide +kernel
theorem actual1231at220 : fitRange 12 3 1 c1231 220 10 = true := by decide +kernel
theorem actual1231at230 : fitRange 12 3 1 c1231 230 10 = true := by decide +kernel
theorem actual1231at240 : fitRange 12 3 1 c1231 240 10 = true := by decide +kernel
theorem actual1231at250 : fitRange 12 3 1 c1231 250 10 = true := by decide +kernel
theorem actual1231at260 : fitRange 12 3 1 c1231 260 10 = true := by decide +kernel
theorem actual1231at270 : fitRange 12 3 1 c1231 270 10 = true := by decide +kernel
theorem actual1231at280 : fitRange 12 3 1 c1231 280 10 = true := by decide +kernel
theorem actual1231at290 : fitRange 12 3 1 c1231 290 10 = true := by decide +kernel
theorem actual1231at300 : fitRange 12 3 1 c1231 300 10 = true := by decide +kernel
theorem actual1231at310 : fitRange 12 3 1 c1231 310 10 = true := by decide +kernel
theorem actual1231at320 : fitRange 12 3 1 c1231 320 4 = true := by decide +kernel

theorem fitted1231 : Fitted 12 3 1 c1231 := by
  have h : central 12 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at0 actual1231at10) (fit_append (x:=10) (y:=10) actual1231at20 actual1231at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at40 actual1231at50) (fit_append (x:=10) (y:=10) actual1231at60 actual1231at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at80 actual1231at90) (fit_append (x:=10) (y:=10) actual1231at100 actual1231at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at120 actual1231at130) (fit_append (x:=10) (y:=10) actual1231at140 actual1231at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at160 actual1231at170) (fit_append (x:=10) (y:=10) actual1231at180 actual1231at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at200 actual1231at210) (fit_append (x:=10) (y:=10) actual1231at220 actual1231at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1231at240 actual1231at250) (fit_append (x:=10) (y:=10) actual1231at260 actual1231at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1231at280 actual1231at290) (fit_append (x:=10) (y:=14) actual1231at300 (fit_append (x:=10) (y:=4) actual1231at310 actual1231at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1231
