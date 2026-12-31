import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1203

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1203at0 : fitRange 12 0 3 c1203 0 10 = true := by decide +kernel
theorem actual1203at10 : fitRange 12 0 3 c1203 10 10 = true := by decide +kernel
theorem actual1203at20 : fitRange 12 0 3 c1203 20 10 = true := by decide +kernel
theorem actual1203at30 : fitRange 12 0 3 c1203 30 10 = true := by decide +kernel
theorem actual1203at40 : fitRange 12 0 3 c1203 40 10 = true := by decide +kernel
theorem actual1203at50 : fitRange 12 0 3 c1203 50 10 = true := by decide +kernel
theorem actual1203at60 : fitRange 12 0 3 c1203 60 10 = true := by decide +kernel
theorem actual1203at70 : fitRange 12 0 3 c1203 70 10 = true := by decide +kernel
theorem actual1203at80 : fitRange 12 0 3 c1203 80 10 = true := by decide +kernel
theorem actual1203at90 : fitRange 12 0 3 c1203 90 10 = true := by decide +kernel
theorem actual1203at100 : fitRange 12 0 3 c1203 100 10 = true := by decide +kernel
theorem actual1203at110 : fitRange 12 0 3 c1203 110 10 = true := by decide +kernel
theorem actual1203at120 : fitRange 12 0 3 c1203 120 10 = true := by decide +kernel
theorem actual1203at130 : fitRange 12 0 3 c1203 130 10 = true := by decide +kernel
theorem actual1203at140 : fitRange 12 0 3 c1203 140 10 = true := by decide +kernel
theorem actual1203at150 : fitRange 12 0 3 c1203 150 10 = true := by decide +kernel
theorem actual1203at160 : fitRange 12 0 3 c1203 160 10 = true := by decide +kernel
theorem actual1203at170 : fitRange 12 0 3 c1203 170 10 = true := by decide +kernel
theorem actual1203at180 : fitRange 12 0 3 c1203 180 10 = true := by decide +kernel
theorem actual1203at190 : fitRange 12 0 3 c1203 190 10 = true := by decide +kernel
theorem actual1203at200 : fitRange 12 0 3 c1203 200 10 = true := by decide +kernel
theorem actual1203at210 : fitRange 12 0 3 c1203 210 10 = true := by decide +kernel
theorem actual1203at220 : fitRange 12 0 3 c1203 220 10 = true := by decide +kernel
theorem actual1203at230 : fitRange 12 0 3 c1203 230 10 = true := by decide +kernel
theorem actual1203at240 : fitRange 12 0 3 c1203 240 10 = true := by decide +kernel
theorem actual1203at250 : fitRange 12 0 3 c1203 250 10 = true := by decide +kernel
theorem actual1203at260 : fitRange 12 0 3 c1203 260 10 = true := by decide +kernel
theorem actual1203at270 : fitRange 12 0 3 c1203 270 10 = true := by decide +kernel
theorem actual1203at280 : fitRange 12 0 3 c1203 280 10 = true := by decide +kernel
theorem actual1203at290 : fitRange 12 0 3 c1203 290 10 = true := by decide +kernel
theorem actual1203at300 : fitRange 12 0 3 c1203 300 10 = true := by decide +kernel
theorem actual1203at310 : fitRange 12 0 3 c1203 310 10 = true := by decide +kernel
theorem actual1203at320 : fitRange 12 0 3 c1203 320 4 = true := by decide +kernel

theorem fitted1203 : Fitted 12 0 3 c1203 := by
  have h : central 12 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at0 actual1203at10) (fit_append (x:=10) (y:=10) actual1203at20 actual1203at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at40 actual1203at50) (fit_append (x:=10) (y:=10) actual1203at60 actual1203at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at80 actual1203at90) (fit_append (x:=10) (y:=10) actual1203at100 actual1203at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at120 actual1203at130) (fit_append (x:=10) (y:=10) actual1203at140 actual1203at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at160 actual1203at170) (fit_append (x:=10) (y:=10) actual1203at180 actual1203at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at200 actual1203at210) (fit_append (x:=10) (y:=10) actual1203at220 actual1203at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1203at240 actual1203at250) (fit_append (x:=10) (y:=10) actual1203at260 actual1203at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1203at280 actual1203at290) (fit_append (x:=10) (y:=14) actual1203at300 (fit_append (x:=10) (y:=4) actual1203at310 actual1203at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1203
