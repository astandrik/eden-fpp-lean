import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1003

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1003at0 : fitRange 10 0 3 c1003 0 10 = true := by decide +kernel
theorem actual1003at10 : fitRange 10 0 3 c1003 10 10 = true := by decide +kernel
theorem actual1003at20 : fitRange 10 0 3 c1003 20 10 = true := by decide +kernel
theorem actual1003at30 : fitRange 10 0 3 c1003 30 10 = true := by decide +kernel
theorem actual1003at40 : fitRange 10 0 3 c1003 40 10 = true := by decide +kernel
theorem actual1003at50 : fitRange 10 0 3 c1003 50 10 = true := by decide +kernel
theorem actual1003at60 : fitRange 10 0 3 c1003 60 10 = true := by decide +kernel
theorem actual1003at70 : fitRange 10 0 3 c1003 70 10 = true := by decide +kernel
theorem actual1003at80 : fitRange 10 0 3 c1003 80 10 = true := by decide +kernel
theorem actual1003at90 : fitRange 10 0 3 c1003 90 10 = true := by decide +kernel
theorem actual1003at100 : fitRange 10 0 3 c1003 100 10 = true := by decide +kernel
theorem actual1003at110 : fitRange 10 0 3 c1003 110 10 = true := by decide +kernel
theorem actual1003at120 : fitRange 10 0 3 c1003 120 10 = true := by decide +kernel
theorem actual1003at130 : fitRange 10 0 3 c1003 130 10 = true := by decide +kernel
theorem actual1003at140 : fitRange 10 0 3 c1003 140 10 = true := by decide +kernel
theorem actual1003at150 : fitRange 10 0 3 c1003 150 10 = true := by decide +kernel
theorem actual1003at160 : fitRange 10 0 3 c1003 160 10 = true := by decide +kernel
theorem actual1003at170 : fitRange 10 0 3 c1003 170 10 = true := by decide +kernel
theorem actual1003at180 : fitRange 10 0 3 c1003 180 10 = true := by decide +kernel
theorem actual1003at190 : fitRange 10 0 3 c1003 190 10 = true := by decide +kernel
theorem actual1003at200 : fitRange 10 0 3 c1003 200 10 = true := by decide +kernel
theorem actual1003at210 : fitRange 10 0 3 c1003 210 10 = true := by decide +kernel
theorem actual1003at220 : fitRange 10 0 3 c1003 220 10 = true := by decide +kernel
theorem actual1003at230 : fitRange 10 0 3 c1003 230 10 = true := by decide +kernel
theorem actual1003at240 : fitRange 10 0 3 c1003 240 10 = true := by decide +kernel
theorem actual1003at250 : fitRange 10 0 3 c1003 250 10 = true := by decide +kernel
theorem actual1003at260 : fitRange 10 0 3 c1003 260 10 = true := by decide +kernel
theorem actual1003at270 : fitRange 10 0 3 c1003 270 10 = true := by decide +kernel
theorem actual1003at280 : fitRange 10 0 3 c1003 280 10 = true := by decide +kernel
theorem actual1003at290 : fitRange 10 0 3 c1003 290 10 = true := by decide +kernel
theorem actual1003at300 : fitRange 10 0 3 c1003 300 10 = true := by decide +kernel
theorem actual1003at310 : fitRange 10 0 3 c1003 310 6 = true := by decide +kernel

theorem fitted1003 : Fitted 10 0 3 c1003 := by
  have h : central 10 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at0 actual1003at10) (fit_append (x:=10) (y:=10) actual1003at20 actual1003at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at40 actual1003at50) (fit_append (x:=10) (y:=10) actual1003at60 actual1003at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at80 actual1003at90) (fit_append (x:=10) (y:=10) actual1003at100 actual1003at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at120 actual1003at130) (fit_append (x:=10) (y:=10) actual1003at140 actual1003at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at160 actual1003at170) (fit_append (x:=10) (y:=10) actual1003at180 actual1003at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at200 actual1003at210) (fit_append (x:=10) (y:=10) actual1003at220 actual1003at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1003at240 actual1003at250) (fit_append (x:=10) (y:=10) actual1003at260 actual1003at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1003at280 actual1003at290) (fit_append (x:=10) (y:=6) actual1003at300 actual1003at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1003
