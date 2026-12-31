import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1130

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1130at0 : fitRange 11 3 0 c1130 0 10 = true := by decide +kernel
theorem actual1130at10 : fitRange 11 3 0 c1130 10 10 = true := by decide +kernel
theorem actual1130at20 : fitRange 11 3 0 c1130 20 10 = true := by decide +kernel
theorem actual1130at30 : fitRange 11 3 0 c1130 30 10 = true := by decide +kernel
theorem actual1130at40 : fitRange 11 3 0 c1130 40 10 = true := by decide +kernel
theorem actual1130at50 : fitRange 11 3 0 c1130 50 10 = true := by decide +kernel
theorem actual1130at60 : fitRange 11 3 0 c1130 60 10 = true := by decide +kernel
theorem actual1130at70 : fitRange 11 3 0 c1130 70 10 = true := by decide +kernel
theorem actual1130at80 : fitRange 11 3 0 c1130 80 10 = true := by decide +kernel
theorem actual1130at90 : fitRange 11 3 0 c1130 90 10 = true := by decide +kernel
theorem actual1130at100 : fitRange 11 3 0 c1130 100 10 = true := by decide +kernel
theorem actual1130at110 : fitRange 11 3 0 c1130 110 10 = true := by decide +kernel
theorem actual1130at120 : fitRange 11 3 0 c1130 120 10 = true := by decide +kernel
theorem actual1130at130 : fitRange 11 3 0 c1130 130 10 = true := by decide +kernel
theorem actual1130at140 : fitRange 11 3 0 c1130 140 10 = true := by decide +kernel
theorem actual1130at150 : fitRange 11 3 0 c1130 150 10 = true := by decide +kernel
theorem actual1130at160 : fitRange 11 3 0 c1130 160 10 = true := by decide +kernel
theorem actual1130at170 : fitRange 11 3 0 c1130 170 10 = true := by decide +kernel
theorem actual1130at180 : fitRange 11 3 0 c1130 180 10 = true := by decide +kernel
theorem actual1130at190 : fitRange 11 3 0 c1130 190 10 = true := by decide +kernel
theorem actual1130at200 : fitRange 11 3 0 c1130 200 10 = true := by decide +kernel
theorem actual1130at210 : fitRange 11 3 0 c1130 210 10 = true := by decide +kernel
theorem actual1130at220 : fitRange 11 3 0 c1130 220 10 = true := by decide +kernel
theorem actual1130at230 : fitRange 11 3 0 c1130 230 10 = true := by decide +kernel
theorem actual1130at240 : fitRange 11 3 0 c1130 240 10 = true := by decide +kernel
theorem actual1130at250 : fitRange 11 3 0 c1130 250 10 = true := by decide +kernel
theorem actual1130at260 : fitRange 11 3 0 c1130 260 10 = true := by decide +kernel
theorem actual1130at270 : fitRange 11 3 0 c1130 270 10 = true := by decide +kernel
theorem actual1130at280 : fitRange 11 3 0 c1130 280 10 = true := by decide +kernel
theorem actual1130at290 : fitRange 11 3 0 c1130 290 10 = true := by decide +kernel
theorem actual1130at300 : fitRange 11 3 0 c1130 300 10 = true := by decide +kernel
theorem actual1130at310 : fitRange 11 3 0 c1130 310 10 = true := by decide +kernel

theorem fitted1130 : Fitted 11 3 0 c1130 := by
  have h : central 11 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at0 actual1130at10) (fit_append (x:=10) (y:=10) actual1130at20 actual1130at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at40 actual1130at50) (fit_append (x:=10) (y:=10) actual1130at60 actual1130at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at80 actual1130at90) (fit_append (x:=10) (y:=10) actual1130at100 actual1130at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at120 actual1130at130) (fit_append (x:=10) (y:=10) actual1130at140 actual1130at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at160 actual1130at170) (fit_append (x:=10) (y:=10) actual1130at180 actual1130at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at200 actual1130at210) (fit_append (x:=10) (y:=10) actual1130at220 actual1130at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at240 actual1130at250) (fit_append (x:=10) (y:=10) actual1130at260 actual1130at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1130at280 actual1130at290) (fit_append (x:=10) (y:=10) actual1130at300 actual1130at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1130
