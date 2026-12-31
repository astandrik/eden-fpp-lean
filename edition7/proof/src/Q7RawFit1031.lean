import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1031

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1031at0 : fitRange 10 3 1 c1031 0 10 = true := by decide +kernel
theorem actual1031at10 : fitRange 10 3 1 c1031 10 10 = true := by decide +kernel
theorem actual1031at20 : fitRange 10 3 1 c1031 20 10 = true := by decide +kernel
theorem actual1031at30 : fitRange 10 3 1 c1031 30 10 = true := by decide +kernel
theorem actual1031at40 : fitRange 10 3 1 c1031 40 10 = true := by decide +kernel
theorem actual1031at50 : fitRange 10 3 1 c1031 50 10 = true := by decide +kernel
theorem actual1031at60 : fitRange 10 3 1 c1031 60 10 = true := by decide +kernel
theorem actual1031at70 : fitRange 10 3 1 c1031 70 10 = true := by decide +kernel
theorem actual1031at80 : fitRange 10 3 1 c1031 80 10 = true := by decide +kernel
theorem actual1031at90 : fitRange 10 3 1 c1031 90 10 = true := by decide +kernel
theorem actual1031at100 : fitRange 10 3 1 c1031 100 10 = true := by decide +kernel
theorem actual1031at110 : fitRange 10 3 1 c1031 110 10 = true := by decide +kernel
theorem actual1031at120 : fitRange 10 3 1 c1031 120 10 = true := by decide +kernel
theorem actual1031at130 : fitRange 10 3 1 c1031 130 10 = true := by decide +kernel
theorem actual1031at140 : fitRange 10 3 1 c1031 140 10 = true := by decide +kernel
theorem actual1031at150 : fitRange 10 3 1 c1031 150 10 = true := by decide +kernel
theorem actual1031at160 : fitRange 10 3 1 c1031 160 10 = true := by decide +kernel
theorem actual1031at170 : fitRange 10 3 1 c1031 170 10 = true := by decide +kernel
theorem actual1031at180 : fitRange 10 3 1 c1031 180 10 = true := by decide +kernel
theorem actual1031at190 : fitRange 10 3 1 c1031 190 10 = true := by decide +kernel
theorem actual1031at200 : fitRange 10 3 1 c1031 200 10 = true := by decide +kernel
theorem actual1031at210 : fitRange 10 3 1 c1031 210 10 = true := by decide +kernel
theorem actual1031at220 : fitRange 10 3 1 c1031 220 10 = true := by decide +kernel
theorem actual1031at230 : fitRange 10 3 1 c1031 230 10 = true := by decide +kernel
theorem actual1031at240 : fitRange 10 3 1 c1031 240 10 = true := by decide +kernel
theorem actual1031at250 : fitRange 10 3 1 c1031 250 10 = true := by decide +kernel
theorem actual1031at260 : fitRange 10 3 1 c1031 260 10 = true := by decide +kernel
theorem actual1031at270 : fitRange 10 3 1 c1031 270 10 = true := by decide +kernel
theorem actual1031at280 : fitRange 10 3 1 c1031 280 10 = true := by decide +kernel
theorem actual1031at290 : fitRange 10 3 1 c1031 290 10 = true := by decide +kernel
theorem actual1031at300 : fitRange 10 3 1 c1031 300 10 = true := by decide +kernel
theorem actual1031at310 : fitRange 10 3 1 c1031 310 6 = true := by decide +kernel

theorem fitted1031 : Fitted 10 3 1 c1031 := by
  have h : central 10 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at0 actual1031at10) (fit_append (x:=10) (y:=10) actual1031at20 actual1031at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at40 actual1031at50) (fit_append (x:=10) (y:=10) actual1031at60 actual1031at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at80 actual1031at90) (fit_append (x:=10) (y:=10) actual1031at100 actual1031at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at120 actual1031at130) (fit_append (x:=10) (y:=10) actual1031at140 actual1031at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at160 actual1031at170) (fit_append (x:=10) (y:=10) actual1031at180 actual1031at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at200 actual1031at210) (fit_append (x:=10) (y:=10) actual1031at220 actual1031at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1031at240 actual1031at250) (fit_append (x:=10) (y:=10) actual1031at260 actual1031at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1031at280 actual1031at290) (fit_append (x:=10) (y:=6) actual1031at300 actual1031at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1031
