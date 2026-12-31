import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1032

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1032at0 : fitRange 10 3 2 c1032 0 10 = true := by decide +kernel
theorem actual1032at10 : fitRange 10 3 2 c1032 10 10 = true := by decide +kernel
theorem actual1032at20 : fitRange 10 3 2 c1032 20 10 = true := by decide +kernel
theorem actual1032at30 : fitRange 10 3 2 c1032 30 10 = true := by decide +kernel
theorem actual1032at40 : fitRange 10 3 2 c1032 40 10 = true := by decide +kernel
theorem actual1032at50 : fitRange 10 3 2 c1032 50 10 = true := by decide +kernel
theorem actual1032at60 : fitRange 10 3 2 c1032 60 10 = true := by decide +kernel
theorem actual1032at70 : fitRange 10 3 2 c1032 70 10 = true := by decide +kernel
theorem actual1032at80 : fitRange 10 3 2 c1032 80 10 = true := by decide +kernel
theorem actual1032at90 : fitRange 10 3 2 c1032 90 10 = true := by decide +kernel
theorem actual1032at100 : fitRange 10 3 2 c1032 100 10 = true := by decide +kernel
theorem actual1032at110 : fitRange 10 3 2 c1032 110 10 = true := by decide +kernel
theorem actual1032at120 : fitRange 10 3 2 c1032 120 10 = true := by decide +kernel
theorem actual1032at130 : fitRange 10 3 2 c1032 130 10 = true := by decide +kernel
theorem actual1032at140 : fitRange 10 3 2 c1032 140 10 = true := by decide +kernel
theorem actual1032at150 : fitRange 10 3 2 c1032 150 10 = true := by decide +kernel
theorem actual1032at160 : fitRange 10 3 2 c1032 160 10 = true := by decide +kernel
theorem actual1032at170 : fitRange 10 3 2 c1032 170 10 = true := by decide +kernel
theorem actual1032at180 : fitRange 10 3 2 c1032 180 10 = true := by decide +kernel
theorem actual1032at190 : fitRange 10 3 2 c1032 190 10 = true := by decide +kernel
theorem actual1032at200 : fitRange 10 3 2 c1032 200 10 = true := by decide +kernel
theorem actual1032at210 : fitRange 10 3 2 c1032 210 10 = true := by decide +kernel
theorem actual1032at220 : fitRange 10 3 2 c1032 220 10 = true := by decide +kernel
theorem actual1032at230 : fitRange 10 3 2 c1032 230 10 = true := by decide +kernel
theorem actual1032at240 : fitRange 10 3 2 c1032 240 10 = true := by decide +kernel
theorem actual1032at250 : fitRange 10 3 2 c1032 250 10 = true := by decide +kernel
theorem actual1032at260 : fitRange 10 3 2 c1032 260 10 = true := by decide +kernel
theorem actual1032at270 : fitRange 10 3 2 c1032 270 10 = true := by decide +kernel
theorem actual1032at280 : fitRange 10 3 2 c1032 280 10 = true := by decide +kernel
theorem actual1032at290 : fitRange 10 3 2 c1032 290 10 = true := by decide +kernel
theorem actual1032at300 : fitRange 10 3 2 c1032 300 10 = true := by decide +kernel
theorem actual1032at310 : fitRange 10 3 2 c1032 310 6 = true := by decide +kernel

theorem fitted1032 : Fitted 10 3 2 c1032 := by
  have h : central 10 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at0 actual1032at10) (fit_append (x:=10) (y:=10) actual1032at20 actual1032at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at40 actual1032at50) (fit_append (x:=10) (y:=10) actual1032at60 actual1032at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at80 actual1032at90) (fit_append (x:=10) (y:=10) actual1032at100 actual1032at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at120 actual1032at130) (fit_append (x:=10) (y:=10) actual1032at140 actual1032at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at160 actual1032at170) (fit_append (x:=10) (y:=10) actual1032at180 actual1032at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at200 actual1032at210) (fit_append (x:=10) (y:=10) actual1032at220 actual1032at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1032at240 actual1032at250) (fit_append (x:=10) (y:=10) actual1032at260 actual1032at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1032at280 actual1032at290) (fit_append (x:=10) (y:=6) actual1032at300 actual1032at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1032
