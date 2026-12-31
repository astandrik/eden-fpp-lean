import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1022

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1022at0 : fitRange 10 2 2 c1022 0 10 = true := by decide +kernel
theorem actual1022at10 : fitRange 10 2 2 c1022 10 10 = true := by decide +kernel
theorem actual1022at20 : fitRange 10 2 2 c1022 20 10 = true := by decide +kernel
theorem actual1022at30 : fitRange 10 2 2 c1022 30 10 = true := by decide +kernel
theorem actual1022at40 : fitRange 10 2 2 c1022 40 10 = true := by decide +kernel
theorem actual1022at50 : fitRange 10 2 2 c1022 50 10 = true := by decide +kernel
theorem actual1022at60 : fitRange 10 2 2 c1022 60 10 = true := by decide +kernel
theorem actual1022at70 : fitRange 10 2 2 c1022 70 10 = true := by decide +kernel
theorem actual1022at80 : fitRange 10 2 2 c1022 80 10 = true := by decide +kernel
theorem actual1022at90 : fitRange 10 2 2 c1022 90 10 = true := by decide +kernel
theorem actual1022at100 : fitRange 10 2 2 c1022 100 10 = true := by decide +kernel
theorem actual1022at110 : fitRange 10 2 2 c1022 110 10 = true := by decide +kernel
theorem actual1022at120 : fitRange 10 2 2 c1022 120 10 = true := by decide +kernel
theorem actual1022at130 : fitRange 10 2 2 c1022 130 10 = true := by decide +kernel
theorem actual1022at140 : fitRange 10 2 2 c1022 140 10 = true := by decide +kernel
theorem actual1022at150 : fitRange 10 2 2 c1022 150 10 = true := by decide +kernel
theorem actual1022at160 : fitRange 10 2 2 c1022 160 10 = true := by decide +kernel
theorem actual1022at170 : fitRange 10 2 2 c1022 170 10 = true := by decide +kernel
theorem actual1022at180 : fitRange 10 2 2 c1022 180 10 = true := by decide +kernel
theorem actual1022at190 : fitRange 10 2 2 c1022 190 10 = true := by decide +kernel
theorem actual1022at200 : fitRange 10 2 2 c1022 200 10 = true := by decide +kernel
theorem actual1022at210 : fitRange 10 2 2 c1022 210 10 = true := by decide +kernel
theorem actual1022at220 : fitRange 10 2 2 c1022 220 10 = true := by decide +kernel
theorem actual1022at230 : fitRange 10 2 2 c1022 230 10 = true := by decide +kernel
theorem actual1022at240 : fitRange 10 2 2 c1022 240 10 = true := by decide +kernel
theorem actual1022at250 : fitRange 10 2 2 c1022 250 10 = true := by decide +kernel
theorem actual1022at260 : fitRange 10 2 2 c1022 260 10 = true := by decide +kernel
theorem actual1022at270 : fitRange 10 2 2 c1022 270 10 = true := by decide +kernel
theorem actual1022at280 : fitRange 10 2 2 c1022 280 10 = true := by decide +kernel
theorem actual1022at290 : fitRange 10 2 2 c1022 290 10 = true := by decide +kernel
theorem actual1022at300 : fitRange 10 2 2 c1022 300 10 = true := by decide +kernel
theorem actual1022at310 : fitRange 10 2 2 c1022 310 6 = true := by decide +kernel

theorem fitted1022 : Fitted 10 2 2 c1022 := by
  have h : central 10 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at0 actual1022at10) (fit_append (x:=10) (y:=10) actual1022at20 actual1022at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at40 actual1022at50) (fit_append (x:=10) (y:=10) actual1022at60 actual1022at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at80 actual1022at90) (fit_append (x:=10) (y:=10) actual1022at100 actual1022at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at120 actual1022at130) (fit_append (x:=10) (y:=10) actual1022at140 actual1022at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at160 actual1022at170) (fit_append (x:=10) (y:=10) actual1022at180 actual1022at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at200 actual1022at210) (fit_append (x:=10) (y:=10) actual1022at220 actual1022at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1022at240 actual1022at250) (fit_append (x:=10) (y:=10) actual1022at260 actual1022at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1022at280 actual1022at290) (fit_append (x:=10) (y:=6) actual1022at300 actual1022at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1022
