import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1030

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1030at0 : fitRange 10 3 0 c1030 0 10 = true := by decide +kernel
theorem actual1030at10 : fitRange 10 3 0 c1030 10 10 = true := by decide +kernel
theorem actual1030at20 : fitRange 10 3 0 c1030 20 10 = true := by decide +kernel
theorem actual1030at30 : fitRange 10 3 0 c1030 30 10 = true := by decide +kernel
theorem actual1030at40 : fitRange 10 3 0 c1030 40 10 = true := by decide +kernel
theorem actual1030at50 : fitRange 10 3 0 c1030 50 10 = true := by decide +kernel
theorem actual1030at60 : fitRange 10 3 0 c1030 60 10 = true := by decide +kernel
theorem actual1030at70 : fitRange 10 3 0 c1030 70 10 = true := by decide +kernel
theorem actual1030at80 : fitRange 10 3 0 c1030 80 10 = true := by decide +kernel
theorem actual1030at90 : fitRange 10 3 0 c1030 90 10 = true := by decide +kernel
theorem actual1030at100 : fitRange 10 3 0 c1030 100 10 = true := by decide +kernel
theorem actual1030at110 : fitRange 10 3 0 c1030 110 10 = true := by decide +kernel
theorem actual1030at120 : fitRange 10 3 0 c1030 120 10 = true := by decide +kernel
theorem actual1030at130 : fitRange 10 3 0 c1030 130 10 = true := by decide +kernel
theorem actual1030at140 : fitRange 10 3 0 c1030 140 10 = true := by decide +kernel
theorem actual1030at150 : fitRange 10 3 0 c1030 150 10 = true := by decide +kernel
theorem actual1030at160 : fitRange 10 3 0 c1030 160 10 = true := by decide +kernel
theorem actual1030at170 : fitRange 10 3 0 c1030 170 10 = true := by decide +kernel
theorem actual1030at180 : fitRange 10 3 0 c1030 180 10 = true := by decide +kernel
theorem actual1030at190 : fitRange 10 3 0 c1030 190 10 = true := by decide +kernel
theorem actual1030at200 : fitRange 10 3 0 c1030 200 10 = true := by decide +kernel
theorem actual1030at210 : fitRange 10 3 0 c1030 210 10 = true := by decide +kernel
theorem actual1030at220 : fitRange 10 3 0 c1030 220 10 = true := by decide +kernel
theorem actual1030at230 : fitRange 10 3 0 c1030 230 10 = true := by decide +kernel
theorem actual1030at240 : fitRange 10 3 0 c1030 240 10 = true := by decide +kernel
theorem actual1030at250 : fitRange 10 3 0 c1030 250 10 = true := by decide +kernel
theorem actual1030at260 : fitRange 10 3 0 c1030 260 10 = true := by decide +kernel
theorem actual1030at270 : fitRange 10 3 0 c1030 270 10 = true := by decide +kernel
theorem actual1030at280 : fitRange 10 3 0 c1030 280 10 = true := by decide +kernel
theorem actual1030at290 : fitRange 10 3 0 c1030 290 10 = true := by decide +kernel
theorem actual1030at300 : fitRange 10 3 0 c1030 300 10 = true := by decide +kernel
theorem actual1030at310 : fitRange 10 3 0 c1030 310 6 = true := by decide +kernel

theorem fitted1030 : Fitted 10 3 0 c1030 := by
  have h : central 10 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at0 actual1030at10) (fit_append (x:=10) (y:=10) actual1030at20 actual1030at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at40 actual1030at50) (fit_append (x:=10) (y:=10) actual1030at60 actual1030at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at80 actual1030at90) (fit_append (x:=10) (y:=10) actual1030at100 actual1030at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at120 actual1030at130) (fit_append (x:=10) (y:=10) actual1030at140 actual1030at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at160 actual1030at170) (fit_append (x:=10) (y:=10) actual1030at180 actual1030at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at200 actual1030at210) (fit_append (x:=10) (y:=10) actual1030at220 actual1030at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1030at240 actual1030at250) (fit_append (x:=10) (y:=10) actual1030at260 actual1030at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1030at280 actual1030at290) (fit_append (x:=10) (y:=6) actual1030at300 actual1030at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1030
