import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1102

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1102at0 : fitRange 11 0 2 c1102 0 10 = true := by decide +kernel
theorem actual1102at10 : fitRange 11 0 2 c1102 10 10 = true := by decide +kernel
theorem actual1102at20 : fitRange 11 0 2 c1102 20 10 = true := by decide +kernel
theorem actual1102at30 : fitRange 11 0 2 c1102 30 10 = true := by decide +kernel
theorem actual1102at40 : fitRange 11 0 2 c1102 40 10 = true := by decide +kernel
theorem actual1102at50 : fitRange 11 0 2 c1102 50 10 = true := by decide +kernel
theorem actual1102at60 : fitRange 11 0 2 c1102 60 10 = true := by decide +kernel
theorem actual1102at70 : fitRange 11 0 2 c1102 70 10 = true := by decide +kernel
theorem actual1102at80 : fitRange 11 0 2 c1102 80 10 = true := by decide +kernel
theorem actual1102at90 : fitRange 11 0 2 c1102 90 10 = true := by decide +kernel
theorem actual1102at100 : fitRange 11 0 2 c1102 100 10 = true := by decide +kernel
theorem actual1102at110 : fitRange 11 0 2 c1102 110 10 = true := by decide +kernel
theorem actual1102at120 : fitRange 11 0 2 c1102 120 10 = true := by decide +kernel
theorem actual1102at130 : fitRange 11 0 2 c1102 130 10 = true := by decide +kernel
theorem actual1102at140 : fitRange 11 0 2 c1102 140 10 = true := by decide +kernel
theorem actual1102at150 : fitRange 11 0 2 c1102 150 10 = true := by decide +kernel
theorem actual1102at160 : fitRange 11 0 2 c1102 160 10 = true := by decide +kernel
theorem actual1102at170 : fitRange 11 0 2 c1102 170 10 = true := by decide +kernel
theorem actual1102at180 : fitRange 11 0 2 c1102 180 10 = true := by decide +kernel
theorem actual1102at190 : fitRange 11 0 2 c1102 190 10 = true := by decide +kernel
theorem actual1102at200 : fitRange 11 0 2 c1102 200 10 = true := by decide +kernel
theorem actual1102at210 : fitRange 11 0 2 c1102 210 10 = true := by decide +kernel
theorem actual1102at220 : fitRange 11 0 2 c1102 220 10 = true := by decide +kernel
theorem actual1102at230 : fitRange 11 0 2 c1102 230 10 = true := by decide +kernel
theorem actual1102at240 : fitRange 11 0 2 c1102 240 10 = true := by decide +kernel
theorem actual1102at250 : fitRange 11 0 2 c1102 250 10 = true := by decide +kernel
theorem actual1102at260 : fitRange 11 0 2 c1102 260 10 = true := by decide +kernel
theorem actual1102at270 : fitRange 11 0 2 c1102 270 10 = true := by decide +kernel
theorem actual1102at280 : fitRange 11 0 2 c1102 280 10 = true := by decide +kernel
theorem actual1102at290 : fitRange 11 0 2 c1102 290 10 = true := by decide +kernel
theorem actual1102at300 : fitRange 11 0 2 c1102 300 10 = true := by decide +kernel
theorem actual1102at310 : fitRange 11 0 2 c1102 310 10 = true := by decide +kernel

theorem fitted1102 : Fitted 11 0 2 c1102 := by
  have h : central 11 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at0 actual1102at10) (fit_append (x:=10) (y:=10) actual1102at20 actual1102at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at40 actual1102at50) (fit_append (x:=10) (y:=10) actual1102at60 actual1102at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at80 actual1102at90) (fit_append (x:=10) (y:=10) actual1102at100 actual1102at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at120 actual1102at130) (fit_append (x:=10) (y:=10) actual1102at140 actual1102at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at160 actual1102at170) (fit_append (x:=10) (y:=10) actual1102at180 actual1102at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at200 actual1102at210) (fit_append (x:=10) (y:=10) actual1102at220 actual1102at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at240 actual1102at250) (fit_append (x:=10) (y:=10) actual1102at260 actual1102at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1102at280 actual1102at290) (fit_append (x:=10) (y:=10) actual1102at300 actual1102at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1102
