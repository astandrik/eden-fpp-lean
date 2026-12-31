import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1202

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1202at0 : fitRange 12 0 2 c1202 0 10 = true := by decide +kernel
theorem actual1202at10 : fitRange 12 0 2 c1202 10 10 = true := by decide +kernel
theorem actual1202at20 : fitRange 12 0 2 c1202 20 10 = true := by decide +kernel
theorem actual1202at30 : fitRange 12 0 2 c1202 30 10 = true := by decide +kernel
theorem actual1202at40 : fitRange 12 0 2 c1202 40 10 = true := by decide +kernel
theorem actual1202at50 : fitRange 12 0 2 c1202 50 10 = true := by decide +kernel
theorem actual1202at60 : fitRange 12 0 2 c1202 60 10 = true := by decide +kernel
theorem actual1202at70 : fitRange 12 0 2 c1202 70 10 = true := by decide +kernel
theorem actual1202at80 : fitRange 12 0 2 c1202 80 10 = true := by decide +kernel
theorem actual1202at90 : fitRange 12 0 2 c1202 90 10 = true := by decide +kernel
theorem actual1202at100 : fitRange 12 0 2 c1202 100 10 = true := by decide +kernel
theorem actual1202at110 : fitRange 12 0 2 c1202 110 10 = true := by decide +kernel
theorem actual1202at120 : fitRange 12 0 2 c1202 120 10 = true := by decide +kernel
theorem actual1202at130 : fitRange 12 0 2 c1202 130 10 = true := by decide +kernel
theorem actual1202at140 : fitRange 12 0 2 c1202 140 10 = true := by decide +kernel
theorem actual1202at150 : fitRange 12 0 2 c1202 150 10 = true := by decide +kernel
theorem actual1202at160 : fitRange 12 0 2 c1202 160 10 = true := by decide +kernel
theorem actual1202at170 : fitRange 12 0 2 c1202 170 10 = true := by decide +kernel
theorem actual1202at180 : fitRange 12 0 2 c1202 180 10 = true := by decide +kernel
theorem actual1202at190 : fitRange 12 0 2 c1202 190 10 = true := by decide +kernel
theorem actual1202at200 : fitRange 12 0 2 c1202 200 10 = true := by decide +kernel
theorem actual1202at210 : fitRange 12 0 2 c1202 210 10 = true := by decide +kernel
theorem actual1202at220 : fitRange 12 0 2 c1202 220 10 = true := by decide +kernel
theorem actual1202at230 : fitRange 12 0 2 c1202 230 10 = true := by decide +kernel
theorem actual1202at240 : fitRange 12 0 2 c1202 240 10 = true := by decide +kernel
theorem actual1202at250 : fitRange 12 0 2 c1202 250 10 = true := by decide +kernel
theorem actual1202at260 : fitRange 12 0 2 c1202 260 10 = true := by decide +kernel
theorem actual1202at270 : fitRange 12 0 2 c1202 270 10 = true := by decide +kernel
theorem actual1202at280 : fitRange 12 0 2 c1202 280 10 = true := by decide +kernel
theorem actual1202at290 : fitRange 12 0 2 c1202 290 10 = true := by decide +kernel
theorem actual1202at300 : fitRange 12 0 2 c1202 300 10 = true := by decide +kernel
theorem actual1202at310 : fitRange 12 0 2 c1202 310 10 = true := by decide +kernel
theorem actual1202at320 : fitRange 12 0 2 c1202 320 4 = true := by decide +kernel

theorem fitted1202 : Fitted 12 0 2 c1202 := by
  have h : central 12 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at0 actual1202at10) (fit_append (x:=10) (y:=10) actual1202at20 actual1202at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at40 actual1202at50) (fit_append (x:=10) (y:=10) actual1202at60 actual1202at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at80 actual1202at90) (fit_append (x:=10) (y:=10) actual1202at100 actual1202at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at120 actual1202at130) (fit_append (x:=10) (y:=10) actual1202at140 actual1202at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at160 actual1202at170) (fit_append (x:=10) (y:=10) actual1202at180 actual1202at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at200 actual1202at210) (fit_append (x:=10) (y:=10) actual1202at220 actual1202at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1202at240 actual1202at250) (fit_append (x:=10) (y:=10) actual1202at260 actual1202at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1202at280 actual1202at290) (fit_append (x:=10) (y:=14) actual1202at300 (fit_append (x:=10) (y:=4) actual1202at310 actual1202at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1202
