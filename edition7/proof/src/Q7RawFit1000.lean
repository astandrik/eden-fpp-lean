import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1000

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1000at0 : fitRange 10 0 0 c1000 0 10 = true := by decide +kernel
theorem actual1000at10 : fitRange 10 0 0 c1000 10 10 = true := by decide +kernel
theorem actual1000at20 : fitRange 10 0 0 c1000 20 10 = true := by decide +kernel
theorem actual1000at30 : fitRange 10 0 0 c1000 30 10 = true := by decide +kernel
theorem actual1000at40 : fitRange 10 0 0 c1000 40 10 = true := by decide +kernel
theorem actual1000at50 : fitRange 10 0 0 c1000 50 10 = true := by decide +kernel
theorem actual1000at60 : fitRange 10 0 0 c1000 60 10 = true := by decide +kernel
theorem actual1000at70 : fitRange 10 0 0 c1000 70 10 = true := by decide +kernel
theorem actual1000at80 : fitRange 10 0 0 c1000 80 10 = true := by decide +kernel
theorem actual1000at90 : fitRange 10 0 0 c1000 90 10 = true := by decide +kernel
theorem actual1000at100 : fitRange 10 0 0 c1000 100 10 = true := by decide +kernel
theorem actual1000at110 : fitRange 10 0 0 c1000 110 10 = true := by decide +kernel
theorem actual1000at120 : fitRange 10 0 0 c1000 120 10 = true := by decide +kernel
theorem actual1000at130 : fitRange 10 0 0 c1000 130 10 = true := by decide +kernel
theorem actual1000at140 : fitRange 10 0 0 c1000 140 10 = true := by decide +kernel
theorem actual1000at150 : fitRange 10 0 0 c1000 150 10 = true := by decide +kernel
theorem actual1000at160 : fitRange 10 0 0 c1000 160 10 = true := by decide +kernel
theorem actual1000at170 : fitRange 10 0 0 c1000 170 10 = true := by decide +kernel
theorem actual1000at180 : fitRange 10 0 0 c1000 180 10 = true := by decide +kernel
theorem actual1000at190 : fitRange 10 0 0 c1000 190 10 = true := by decide +kernel
theorem actual1000at200 : fitRange 10 0 0 c1000 200 10 = true := by decide +kernel
theorem actual1000at210 : fitRange 10 0 0 c1000 210 10 = true := by decide +kernel
theorem actual1000at220 : fitRange 10 0 0 c1000 220 10 = true := by decide +kernel
theorem actual1000at230 : fitRange 10 0 0 c1000 230 10 = true := by decide +kernel
theorem actual1000at240 : fitRange 10 0 0 c1000 240 10 = true := by decide +kernel
theorem actual1000at250 : fitRange 10 0 0 c1000 250 10 = true := by decide +kernel
theorem actual1000at260 : fitRange 10 0 0 c1000 260 10 = true := by decide +kernel
theorem actual1000at270 : fitRange 10 0 0 c1000 270 10 = true := by decide +kernel
theorem actual1000at280 : fitRange 10 0 0 c1000 280 10 = true := by decide +kernel
theorem actual1000at290 : fitRange 10 0 0 c1000 290 10 = true := by decide +kernel
theorem actual1000at300 : fitRange 10 0 0 c1000 300 10 = true := by decide +kernel
theorem actual1000at310 : fitRange 10 0 0 c1000 310 6 = true := by decide +kernel

theorem fitted1000 : Fitted 10 0 0 c1000 := by
  have h : central 10 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at0 actual1000at10) (fit_append (x:=10) (y:=10) actual1000at20 actual1000at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at40 actual1000at50) (fit_append (x:=10) (y:=10) actual1000at60 actual1000at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at80 actual1000at90) (fit_append (x:=10) (y:=10) actual1000at100 actual1000at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at120 actual1000at130) (fit_append (x:=10) (y:=10) actual1000at140 actual1000at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at160 actual1000at170) (fit_append (x:=10) (y:=10) actual1000at180 actual1000at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at200 actual1000at210) (fit_append (x:=10) (y:=10) actual1000at220 actual1000at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1000at240 actual1000at250) (fit_append (x:=10) (y:=10) actual1000at260 actual1000at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1000at280 actual1000at290) (fit_append (x:=10) (y:=6) actual1000at300 actual1000at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1000
