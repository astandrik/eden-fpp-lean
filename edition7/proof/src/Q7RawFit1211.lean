import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1211

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1211at0 : fitRange 12 1 1 c1211 0 10 = true := by decide +kernel
theorem actual1211at10 : fitRange 12 1 1 c1211 10 10 = true := by decide +kernel
theorem actual1211at20 : fitRange 12 1 1 c1211 20 10 = true := by decide +kernel
theorem actual1211at30 : fitRange 12 1 1 c1211 30 10 = true := by decide +kernel
theorem actual1211at40 : fitRange 12 1 1 c1211 40 10 = true := by decide +kernel
theorem actual1211at50 : fitRange 12 1 1 c1211 50 10 = true := by decide +kernel
theorem actual1211at60 : fitRange 12 1 1 c1211 60 10 = true := by decide +kernel
theorem actual1211at70 : fitRange 12 1 1 c1211 70 10 = true := by decide +kernel
theorem actual1211at80 : fitRange 12 1 1 c1211 80 10 = true := by decide +kernel
theorem actual1211at90 : fitRange 12 1 1 c1211 90 10 = true := by decide +kernel
theorem actual1211at100 : fitRange 12 1 1 c1211 100 10 = true := by decide +kernel
theorem actual1211at110 : fitRange 12 1 1 c1211 110 10 = true := by decide +kernel
theorem actual1211at120 : fitRange 12 1 1 c1211 120 10 = true := by decide +kernel
theorem actual1211at130 : fitRange 12 1 1 c1211 130 10 = true := by decide +kernel
theorem actual1211at140 : fitRange 12 1 1 c1211 140 10 = true := by decide +kernel
theorem actual1211at150 : fitRange 12 1 1 c1211 150 10 = true := by decide +kernel
theorem actual1211at160 : fitRange 12 1 1 c1211 160 10 = true := by decide +kernel
theorem actual1211at170 : fitRange 12 1 1 c1211 170 10 = true := by decide +kernel
theorem actual1211at180 : fitRange 12 1 1 c1211 180 10 = true := by decide +kernel
theorem actual1211at190 : fitRange 12 1 1 c1211 190 10 = true := by decide +kernel
theorem actual1211at200 : fitRange 12 1 1 c1211 200 10 = true := by decide +kernel
theorem actual1211at210 : fitRange 12 1 1 c1211 210 10 = true := by decide +kernel
theorem actual1211at220 : fitRange 12 1 1 c1211 220 10 = true := by decide +kernel
theorem actual1211at230 : fitRange 12 1 1 c1211 230 10 = true := by decide +kernel
theorem actual1211at240 : fitRange 12 1 1 c1211 240 10 = true := by decide +kernel
theorem actual1211at250 : fitRange 12 1 1 c1211 250 10 = true := by decide +kernel
theorem actual1211at260 : fitRange 12 1 1 c1211 260 10 = true := by decide +kernel
theorem actual1211at270 : fitRange 12 1 1 c1211 270 10 = true := by decide +kernel
theorem actual1211at280 : fitRange 12 1 1 c1211 280 10 = true := by decide +kernel
theorem actual1211at290 : fitRange 12 1 1 c1211 290 10 = true := by decide +kernel
theorem actual1211at300 : fitRange 12 1 1 c1211 300 10 = true := by decide +kernel
theorem actual1211at310 : fitRange 12 1 1 c1211 310 10 = true := by decide +kernel
theorem actual1211at320 : fitRange 12 1 1 c1211 320 4 = true := by decide +kernel

theorem fitted1211 : Fitted 12 1 1 c1211 := by
  have h : central 12 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at0 actual1211at10) (fit_append (x:=10) (y:=10) actual1211at20 actual1211at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at40 actual1211at50) (fit_append (x:=10) (y:=10) actual1211at60 actual1211at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at80 actual1211at90) (fit_append (x:=10) (y:=10) actual1211at100 actual1211at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at120 actual1211at130) (fit_append (x:=10) (y:=10) actual1211at140 actual1211at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at160 actual1211at170) (fit_append (x:=10) (y:=10) actual1211at180 actual1211at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at200 actual1211at210) (fit_append (x:=10) (y:=10) actual1211at220 actual1211at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1211at240 actual1211at250) (fit_append (x:=10) (y:=10) actual1211at260 actual1211at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1211at280 actual1211at290) (fit_append (x:=10) (y:=14) actual1211at300 (fit_append (x:=10) (y:=4) actual1211at310 actual1211at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1211
