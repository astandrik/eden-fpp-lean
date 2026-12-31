import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1112

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1112at0 : fitRange 11 1 2 c1112 0 10 = true := by decide +kernel
theorem actual1112at10 : fitRange 11 1 2 c1112 10 10 = true := by decide +kernel
theorem actual1112at20 : fitRange 11 1 2 c1112 20 10 = true := by decide +kernel
theorem actual1112at30 : fitRange 11 1 2 c1112 30 10 = true := by decide +kernel
theorem actual1112at40 : fitRange 11 1 2 c1112 40 10 = true := by decide +kernel
theorem actual1112at50 : fitRange 11 1 2 c1112 50 10 = true := by decide +kernel
theorem actual1112at60 : fitRange 11 1 2 c1112 60 10 = true := by decide +kernel
theorem actual1112at70 : fitRange 11 1 2 c1112 70 10 = true := by decide +kernel
theorem actual1112at80 : fitRange 11 1 2 c1112 80 10 = true := by decide +kernel
theorem actual1112at90 : fitRange 11 1 2 c1112 90 10 = true := by decide +kernel
theorem actual1112at100 : fitRange 11 1 2 c1112 100 10 = true := by decide +kernel
theorem actual1112at110 : fitRange 11 1 2 c1112 110 10 = true := by decide +kernel
theorem actual1112at120 : fitRange 11 1 2 c1112 120 10 = true := by decide +kernel
theorem actual1112at130 : fitRange 11 1 2 c1112 130 10 = true := by decide +kernel
theorem actual1112at140 : fitRange 11 1 2 c1112 140 10 = true := by decide +kernel
theorem actual1112at150 : fitRange 11 1 2 c1112 150 10 = true := by decide +kernel
theorem actual1112at160 : fitRange 11 1 2 c1112 160 10 = true := by decide +kernel
theorem actual1112at170 : fitRange 11 1 2 c1112 170 10 = true := by decide +kernel
theorem actual1112at180 : fitRange 11 1 2 c1112 180 10 = true := by decide +kernel
theorem actual1112at190 : fitRange 11 1 2 c1112 190 10 = true := by decide +kernel
theorem actual1112at200 : fitRange 11 1 2 c1112 200 10 = true := by decide +kernel
theorem actual1112at210 : fitRange 11 1 2 c1112 210 10 = true := by decide +kernel
theorem actual1112at220 : fitRange 11 1 2 c1112 220 10 = true := by decide +kernel
theorem actual1112at230 : fitRange 11 1 2 c1112 230 10 = true := by decide +kernel
theorem actual1112at240 : fitRange 11 1 2 c1112 240 10 = true := by decide +kernel
theorem actual1112at250 : fitRange 11 1 2 c1112 250 10 = true := by decide +kernel
theorem actual1112at260 : fitRange 11 1 2 c1112 260 10 = true := by decide +kernel
theorem actual1112at270 : fitRange 11 1 2 c1112 270 10 = true := by decide +kernel
theorem actual1112at280 : fitRange 11 1 2 c1112 280 10 = true := by decide +kernel
theorem actual1112at290 : fitRange 11 1 2 c1112 290 10 = true := by decide +kernel
theorem actual1112at300 : fitRange 11 1 2 c1112 300 10 = true := by decide +kernel
theorem actual1112at310 : fitRange 11 1 2 c1112 310 10 = true := by decide +kernel

theorem fitted1112 : Fitted 11 1 2 c1112 := by
  have h : central 11 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at0 actual1112at10) (fit_append (x:=10) (y:=10) actual1112at20 actual1112at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at40 actual1112at50) (fit_append (x:=10) (y:=10) actual1112at60 actual1112at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at80 actual1112at90) (fit_append (x:=10) (y:=10) actual1112at100 actual1112at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at120 actual1112at130) (fit_append (x:=10) (y:=10) actual1112at140 actual1112at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at160 actual1112at170) (fit_append (x:=10) (y:=10) actual1112at180 actual1112at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at200 actual1112at210) (fit_append (x:=10) (y:=10) actual1112at220 actual1112at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at240 actual1112at250) (fit_append (x:=10) (y:=10) actual1112at260 actual1112at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1112at280 actual1112at290) (fit_append (x:=10) (y:=10) actual1112at300 actual1112at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1112
