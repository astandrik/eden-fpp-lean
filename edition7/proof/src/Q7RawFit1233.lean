import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1233

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1233at0 : fitRange 12 3 3 c1233 0 10 = true := by decide +kernel
theorem actual1233at10 : fitRange 12 3 3 c1233 10 10 = true := by decide +kernel
theorem actual1233at20 : fitRange 12 3 3 c1233 20 10 = true := by decide +kernel
theorem actual1233at30 : fitRange 12 3 3 c1233 30 10 = true := by decide +kernel
theorem actual1233at40 : fitRange 12 3 3 c1233 40 10 = true := by decide +kernel
theorem actual1233at50 : fitRange 12 3 3 c1233 50 10 = true := by decide +kernel
theorem actual1233at60 : fitRange 12 3 3 c1233 60 10 = true := by decide +kernel
theorem actual1233at70 : fitRange 12 3 3 c1233 70 10 = true := by decide +kernel
theorem actual1233at80 : fitRange 12 3 3 c1233 80 10 = true := by decide +kernel
theorem actual1233at90 : fitRange 12 3 3 c1233 90 10 = true := by decide +kernel
theorem actual1233at100 : fitRange 12 3 3 c1233 100 10 = true := by decide +kernel
theorem actual1233at110 : fitRange 12 3 3 c1233 110 10 = true := by decide +kernel
theorem actual1233at120 : fitRange 12 3 3 c1233 120 10 = true := by decide +kernel
theorem actual1233at130 : fitRange 12 3 3 c1233 130 10 = true := by decide +kernel
theorem actual1233at140 : fitRange 12 3 3 c1233 140 10 = true := by decide +kernel
theorem actual1233at150 : fitRange 12 3 3 c1233 150 10 = true := by decide +kernel
theorem actual1233at160 : fitRange 12 3 3 c1233 160 10 = true := by decide +kernel
theorem actual1233at170 : fitRange 12 3 3 c1233 170 10 = true := by decide +kernel
theorem actual1233at180 : fitRange 12 3 3 c1233 180 10 = true := by decide +kernel
theorem actual1233at190 : fitRange 12 3 3 c1233 190 10 = true := by decide +kernel
theorem actual1233at200 : fitRange 12 3 3 c1233 200 10 = true := by decide +kernel
theorem actual1233at210 : fitRange 12 3 3 c1233 210 10 = true := by decide +kernel
theorem actual1233at220 : fitRange 12 3 3 c1233 220 10 = true := by decide +kernel
theorem actual1233at230 : fitRange 12 3 3 c1233 230 10 = true := by decide +kernel
theorem actual1233at240 : fitRange 12 3 3 c1233 240 10 = true := by decide +kernel
theorem actual1233at250 : fitRange 12 3 3 c1233 250 10 = true := by decide +kernel
theorem actual1233at260 : fitRange 12 3 3 c1233 260 10 = true := by decide +kernel
theorem actual1233at270 : fitRange 12 3 3 c1233 270 10 = true := by decide +kernel
theorem actual1233at280 : fitRange 12 3 3 c1233 280 10 = true := by decide +kernel
theorem actual1233at290 : fitRange 12 3 3 c1233 290 10 = true := by decide +kernel
theorem actual1233at300 : fitRange 12 3 3 c1233 300 10 = true := by decide +kernel
theorem actual1233at310 : fitRange 12 3 3 c1233 310 10 = true := by decide +kernel
theorem actual1233at320 : fitRange 12 3 3 c1233 320 4 = true := by decide +kernel

theorem fitted1233 : Fitted 12 3 3 c1233 := by
  have h : central 12 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at0 actual1233at10) (fit_append (x:=10) (y:=10) actual1233at20 actual1233at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at40 actual1233at50) (fit_append (x:=10) (y:=10) actual1233at60 actual1233at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at80 actual1233at90) (fit_append (x:=10) (y:=10) actual1233at100 actual1233at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at120 actual1233at130) (fit_append (x:=10) (y:=10) actual1233at140 actual1233at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at160 actual1233at170) (fit_append (x:=10) (y:=10) actual1233at180 actual1233at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at200 actual1233at210) (fit_append (x:=10) (y:=10) actual1233at220 actual1233at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1233at240 actual1233at250) (fit_append (x:=10) (y:=10) actual1233at260 actual1233at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1233at280 actual1233at290) (fit_append (x:=10) (y:=14) actual1233at300 (fit_append (x:=10) (y:=4) actual1233at310 actual1233at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1233
