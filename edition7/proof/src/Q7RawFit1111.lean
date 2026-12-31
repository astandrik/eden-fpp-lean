import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1111

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1111at0 : fitRange 11 1 1 c1111 0 10 = true := by decide +kernel
theorem actual1111at10 : fitRange 11 1 1 c1111 10 10 = true := by decide +kernel
theorem actual1111at20 : fitRange 11 1 1 c1111 20 10 = true := by decide +kernel
theorem actual1111at30 : fitRange 11 1 1 c1111 30 10 = true := by decide +kernel
theorem actual1111at40 : fitRange 11 1 1 c1111 40 10 = true := by decide +kernel
theorem actual1111at50 : fitRange 11 1 1 c1111 50 10 = true := by decide +kernel
theorem actual1111at60 : fitRange 11 1 1 c1111 60 10 = true := by decide +kernel
theorem actual1111at70 : fitRange 11 1 1 c1111 70 10 = true := by decide +kernel
theorem actual1111at80 : fitRange 11 1 1 c1111 80 10 = true := by decide +kernel
theorem actual1111at90 : fitRange 11 1 1 c1111 90 10 = true := by decide +kernel
theorem actual1111at100 : fitRange 11 1 1 c1111 100 10 = true := by decide +kernel
theorem actual1111at110 : fitRange 11 1 1 c1111 110 10 = true := by decide +kernel
theorem actual1111at120 : fitRange 11 1 1 c1111 120 10 = true := by decide +kernel
theorem actual1111at130 : fitRange 11 1 1 c1111 130 10 = true := by decide +kernel
theorem actual1111at140 : fitRange 11 1 1 c1111 140 10 = true := by decide +kernel
theorem actual1111at150 : fitRange 11 1 1 c1111 150 10 = true := by decide +kernel
theorem actual1111at160 : fitRange 11 1 1 c1111 160 10 = true := by decide +kernel
theorem actual1111at170 : fitRange 11 1 1 c1111 170 10 = true := by decide +kernel
theorem actual1111at180 : fitRange 11 1 1 c1111 180 10 = true := by decide +kernel
theorem actual1111at190 : fitRange 11 1 1 c1111 190 10 = true := by decide +kernel
theorem actual1111at200 : fitRange 11 1 1 c1111 200 10 = true := by decide +kernel
theorem actual1111at210 : fitRange 11 1 1 c1111 210 10 = true := by decide +kernel
theorem actual1111at220 : fitRange 11 1 1 c1111 220 10 = true := by decide +kernel
theorem actual1111at230 : fitRange 11 1 1 c1111 230 10 = true := by decide +kernel
theorem actual1111at240 : fitRange 11 1 1 c1111 240 10 = true := by decide +kernel
theorem actual1111at250 : fitRange 11 1 1 c1111 250 10 = true := by decide +kernel
theorem actual1111at260 : fitRange 11 1 1 c1111 260 10 = true := by decide +kernel
theorem actual1111at270 : fitRange 11 1 1 c1111 270 10 = true := by decide +kernel
theorem actual1111at280 : fitRange 11 1 1 c1111 280 10 = true := by decide +kernel
theorem actual1111at290 : fitRange 11 1 1 c1111 290 10 = true := by decide +kernel
theorem actual1111at300 : fitRange 11 1 1 c1111 300 10 = true := by decide +kernel
theorem actual1111at310 : fitRange 11 1 1 c1111 310 10 = true := by decide +kernel

theorem fitted1111 : Fitted 11 1 1 c1111 := by
  have h : central 11 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at0 actual1111at10) (fit_append (x:=10) (y:=10) actual1111at20 actual1111at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at40 actual1111at50) (fit_append (x:=10) (y:=10) actual1111at60 actual1111at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at80 actual1111at90) (fit_append (x:=10) (y:=10) actual1111at100 actual1111at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at120 actual1111at130) (fit_append (x:=10) (y:=10) actual1111at140 actual1111at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at160 actual1111at170) (fit_append (x:=10) (y:=10) actual1111at180 actual1111at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at200 actual1111at210) (fit_append (x:=10) (y:=10) actual1111at220 actual1111at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at240 actual1111at250) (fit_append (x:=10) (y:=10) actual1111at260 actual1111at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1111at280 actual1111at290) (fit_append (x:=10) (y:=10) actual1111at300 actual1111at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1111
