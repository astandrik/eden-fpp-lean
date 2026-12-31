import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1021

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1021at0 : fitRange 10 2 1 c1021 0 10 = true := by decide +kernel
theorem actual1021at10 : fitRange 10 2 1 c1021 10 10 = true := by decide +kernel
theorem actual1021at20 : fitRange 10 2 1 c1021 20 10 = true := by decide +kernel
theorem actual1021at30 : fitRange 10 2 1 c1021 30 10 = true := by decide +kernel
theorem actual1021at40 : fitRange 10 2 1 c1021 40 10 = true := by decide +kernel
theorem actual1021at50 : fitRange 10 2 1 c1021 50 10 = true := by decide +kernel
theorem actual1021at60 : fitRange 10 2 1 c1021 60 10 = true := by decide +kernel
theorem actual1021at70 : fitRange 10 2 1 c1021 70 10 = true := by decide +kernel
theorem actual1021at80 : fitRange 10 2 1 c1021 80 10 = true := by decide +kernel
theorem actual1021at90 : fitRange 10 2 1 c1021 90 10 = true := by decide +kernel
theorem actual1021at100 : fitRange 10 2 1 c1021 100 10 = true := by decide +kernel
theorem actual1021at110 : fitRange 10 2 1 c1021 110 10 = true := by decide +kernel
theorem actual1021at120 : fitRange 10 2 1 c1021 120 10 = true := by decide +kernel
theorem actual1021at130 : fitRange 10 2 1 c1021 130 10 = true := by decide +kernel
theorem actual1021at140 : fitRange 10 2 1 c1021 140 10 = true := by decide +kernel
theorem actual1021at150 : fitRange 10 2 1 c1021 150 10 = true := by decide +kernel
theorem actual1021at160 : fitRange 10 2 1 c1021 160 10 = true := by decide +kernel
theorem actual1021at170 : fitRange 10 2 1 c1021 170 10 = true := by decide +kernel
theorem actual1021at180 : fitRange 10 2 1 c1021 180 10 = true := by decide +kernel
theorem actual1021at190 : fitRange 10 2 1 c1021 190 10 = true := by decide +kernel
theorem actual1021at200 : fitRange 10 2 1 c1021 200 10 = true := by decide +kernel
theorem actual1021at210 : fitRange 10 2 1 c1021 210 10 = true := by decide +kernel
theorem actual1021at220 : fitRange 10 2 1 c1021 220 10 = true := by decide +kernel
theorem actual1021at230 : fitRange 10 2 1 c1021 230 10 = true := by decide +kernel
theorem actual1021at240 : fitRange 10 2 1 c1021 240 10 = true := by decide +kernel
theorem actual1021at250 : fitRange 10 2 1 c1021 250 10 = true := by decide +kernel
theorem actual1021at260 : fitRange 10 2 1 c1021 260 10 = true := by decide +kernel
theorem actual1021at270 : fitRange 10 2 1 c1021 270 10 = true := by decide +kernel
theorem actual1021at280 : fitRange 10 2 1 c1021 280 10 = true := by decide +kernel
theorem actual1021at290 : fitRange 10 2 1 c1021 290 10 = true := by decide +kernel
theorem actual1021at300 : fitRange 10 2 1 c1021 300 10 = true := by decide +kernel
theorem actual1021at310 : fitRange 10 2 1 c1021 310 6 = true := by decide +kernel

theorem fitted1021 : Fitted 10 2 1 c1021 := by
  have h : central 10 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at0 actual1021at10) (fit_append (x:=10) (y:=10) actual1021at20 actual1021at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at40 actual1021at50) (fit_append (x:=10) (y:=10) actual1021at60 actual1021at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at80 actual1021at90) (fit_append (x:=10) (y:=10) actual1021at100 actual1021at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at120 actual1021at130) (fit_append (x:=10) (y:=10) actual1021at140 actual1021at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at160 actual1021at170) (fit_append (x:=10) (y:=10) actual1021at180 actual1021at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at200 actual1021at210) (fit_append (x:=10) (y:=10) actual1021at220 actual1021at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1021at240 actual1021at250) (fit_append (x:=10) (y:=10) actual1021at260 actual1021at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1021at280 actual1021at290) (fit_append (x:=10) (y:=6) actual1021at300 actual1021at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1021
