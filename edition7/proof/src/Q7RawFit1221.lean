import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1221

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1221at0 : fitRange 12 2 1 c1221 0 10 = true := by decide +kernel
theorem actual1221at10 : fitRange 12 2 1 c1221 10 10 = true := by decide +kernel
theorem actual1221at20 : fitRange 12 2 1 c1221 20 10 = true := by decide +kernel
theorem actual1221at30 : fitRange 12 2 1 c1221 30 10 = true := by decide +kernel
theorem actual1221at40 : fitRange 12 2 1 c1221 40 10 = true := by decide +kernel
theorem actual1221at50 : fitRange 12 2 1 c1221 50 10 = true := by decide +kernel
theorem actual1221at60 : fitRange 12 2 1 c1221 60 10 = true := by decide +kernel
theorem actual1221at70 : fitRange 12 2 1 c1221 70 10 = true := by decide +kernel
theorem actual1221at80 : fitRange 12 2 1 c1221 80 10 = true := by decide +kernel
theorem actual1221at90 : fitRange 12 2 1 c1221 90 10 = true := by decide +kernel
theorem actual1221at100 : fitRange 12 2 1 c1221 100 10 = true := by decide +kernel
theorem actual1221at110 : fitRange 12 2 1 c1221 110 10 = true := by decide +kernel
theorem actual1221at120 : fitRange 12 2 1 c1221 120 10 = true := by decide +kernel
theorem actual1221at130 : fitRange 12 2 1 c1221 130 10 = true := by decide +kernel
theorem actual1221at140 : fitRange 12 2 1 c1221 140 10 = true := by decide +kernel
theorem actual1221at150 : fitRange 12 2 1 c1221 150 10 = true := by decide +kernel
theorem actual1221at160 : fitRange 12 2 1 c1221 160 10 = true := by decide +kernel
theorem actual1221at170 : fitRange 12 2 1 c1221 170 10 = true := by decide +kernel
theorem actual1221at180 : fitRange 12 2 1 c1221 180 10 = true := by decide +kernel
theorem actual1221at190 : fitRange 12 2 1 c1221 190 10 = true := by decide +kernel
theorem actual1221at200 : fitRange 12 2 1 c1221 200 10 = true := by decide +kernel
theorem actual1221at210 : fitRange 12 2 1 c1221 210 10 = true := by decide +kernel
theorem actual1221at220 : fitRange 12 2 1 c1221 220 10 = true := by decide +kernel
theorem actual1221at230 : fitRange 12 2 1 c1221 230 10 = true := by decide +kernel
theorem actual1221at240 : fitRange 12 2 1 c1221 240 10 = true := by decide +kernel
theorem actual1221at250 : fitRange 12 2 1 c1221 250 10 = true := by decide +kernel
theorem actual1221at260 : fitRange 12 2 1 c1221 260 10 = true := by decide +kernel
theorem actual1221at270 : fitRange 12 2 1 c1221 270 10 = true := by decide +kernel
theorem actual1221at280 : fitRange 12 2 1 c1221 280 10 = true := by decide +kernel
theorem actual1221at290 : fitRange 12 2 1 c1221 290 10 = true := by decide +kernel
theorem actual1221at300 : fitRange 12 2 1 c1221 300 10 = true := by decide +kernel
theorem actual1221at310 : fitRange 12 2 1 c1221 310 10 = true := by decide +kernel
theorem actual1221at320 : fitRange 12 2 1 c1221 320 4 = true := by decide +kernel

theorem fitted1221 : Fitted 12 2 1 c1221 := by
  have h : central 12 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at0 actual1221at10) (fit_append (x:=10) (y:=10) actual1221at20 actual1221at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at40 actual1221at50) (fit_append (x:=10) (y:=10) actual1221at60 actual1221at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at80 actual1221at90) (fit_append (x:=10) (y:=10) actual1221at100 actual1221at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at120 actual1221at130) (fit_append (x:=10) (y:=10) actual1221at140 actual1221at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at160 actual1221at170) (fit_append (x:=10) (y:=10) actual1221at180 actual1221at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at200 actual1221at210) (fit_append (x:=10) (y:=10) actual1221at220 actual1221at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1221at240 actual1221at250) (fit_append (x:=10) (y:=10) actual1221at260 actual1221at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1221at280 actual1221at290) (fit_append (x:=10) (y:=14) actual1221at300 (fit_append (x:=10) (y:=4) actual1221at310 actual1221at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1221
