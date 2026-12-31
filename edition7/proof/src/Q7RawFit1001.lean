import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1001

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1001at0 : fitRange 10 0 1 c1001 0 10 = true := by decide +kernel
theorem actual1001at10 : fitRange 10 0 1 c1001 10 10 = true := by decide +kernel
theorem actual1001at20 : fitRange 10 0 1 c1001 20 10 = true := by decide +kernel
theorem actual1001at30 : fitRange 10 0 1 c1001 30 10 = true := by decide +kernel
theorem actual1001at40 : fitRange 10 0 1 c1001 40 10 = true := by decide +kernel
theorem actual1001at50 : fitRange 10 0 1 c1001 50 10 = true := by decide +kernel
theorem actual1001at60 : fitRange 10 0 1 c1001 60 10 = true := by decide +kernel
theorem actual1001at70 : fitRange 10 0 1 c1001 70 10 = true := by decide +kernel
theorem actual1001at80 : fitRange 10 0 1 c1001 80 10 = true := by decide +kernel
theorem actual1001at90 : fitRange 10 0 1 c1001 90 10 = true := by decide +kernel
theorem actual1001at100 : fitRange 10 0 1 c1001 100 10 = true := by decide +kernel
theorem actual1001at110 : fitRange 10 0 1 c1001 110 10 = true := by decide +kernel
theorem actual1001at120 : fitRange 10 0 1 c1001 120 10 = true := by decide +kernel
theorem actual1001at130 : fitRange 10 0 1 c1001 130 10 = true := by decide +kernel
theorem actual1001at140 : fitRange 10 0 1 c1001 140 10 = true := by decide +kernel
theorem actual1001at150 : fitRange 10 0 1 c1001 150 10 = true := by decide +kernel
theorem actual1001at160 : fitRange 10 0 1 c1001 160 10 = true := by decide +kernel
theorem actual1001at170 : fitRange 10 0 1 c1001 170 10 = true := by decide +kernel
theorem actual1001at180 : fitRange 10 0 1 c1001 180 10 = true := by decide +kernel
theorem actual1001at190 : fitRange 10 0 1 c1001 190 10 = true := by decide +kernel
theorem actual1001at200 : fitRange 10 0 1 c1001 200 10 = true := by decide +kernel
theorem actual1001at210 : fitRange 10 0 1 c1001 210 10 = true := by decide +kernel
theorem actual1001at220 : fitRange 10 0 1 c1001 220 10 = true := by decide +kernel
theorem actual1001at230 : fitRange 10 0 1 c1001 230 10 = true := by decide +kernel
theorem actual1001at240 : fitRange 10 0 1 c1001 240 10 = true := by decide +kernel
theorem actual1001at250 : fitRange 10 0 1 c1001 250 10 = true := by decide +kernel
theorem actual1001at260 : fitRange 10 0 1 c1001 260 10 = true := by decide +kernel
theorem actual1001at270 : fitRange 10 0 1 c1001 270 10 = true := by decide +kernel
theorem actual1001at280 : fitRange 10 0 1 c1001 280 10 = true := by decide +kernel
theorem actual1001at290 : fitRange 10 0 1 c1001 290 10 = true := by decide +kernel
theorem actual1001at300 : fitRange 10 0 1 c1001 300 10 = true := by decide +kernel
theorem actual1001at310 : fitRange 10 0 1 c1001 310 6 = true := by decide +kernel

theorem fitted1001 : Fitted 10 0 1 c1001 := by
  have h : central 10 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at0 actual1001at10) (fit_append (x:=10) (y:=10) actual1001at20 actual1001at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at40 actual1001at50) (fit_append (x:=10) (y:=10) actual1001at60 actual1001at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at80 actual1001at90) (fit_append (x:=10) (y:=10) actual1001at100 actual1001at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at120 actual1001at130) (fit_append (x:=10) (y:=10) actual1001at140 actual1001at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at160 actual1001at170) (fit_append (x:=10) (y:=10) actual1001at180 actual1001at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at200 actual1001at210) (fit_append (x:=10) (y:=10) actual1001at220 actual1001at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1001at240 actual1001at250) (fit_append (x:=10) (y:=10) actual1001at260 actual1001at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1001at280 actual1001at290) (fit_append (x:=10) (y:=6) actual1001at300 actual1001at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1001
