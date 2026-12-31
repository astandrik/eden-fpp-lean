import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1113

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1113at0 : fitRange 11 1 3 c1113 0 10 = true := by decide +kernel
theorem actual1113at10 : fitRange 11 1 3 c1113 10 10 = true := by decide +kernel
theorem actual1113at20 : fitRange 11 1 3 c1113 20 10 = true := by decide +kernel
theorem actual1113at30 : fitRange 11 1 3 c1113 30 10 = true := by decide +kernel
theorem actual1113at40 : fitRange 11 1 3 c1113 40 10 = true := by decide +kernel
theorem actual1113at50 : fitRange 11 1 3 c1113 50 10 = true := by decide +kernel
theorem actual1113at60 : fitRange 11 1 3 c1113 60 10 = true := by decide +kernel
theorem actual1113at70 : fitRange 11 1 3 c1113 70 10 = true := by decide +kernel
theorem actual1113at80 : fitRange 11 1 3 c1113 80 10 = true := by decide +kernel
theorem actual1113at90 : fitRange 11 1 3 c1113 90 10 = true := by decide +kernel
theorem actual1113at100 : fitRange 11 1 3 c1113 100 10 = true := by decide +kernel
theorem actual1113at110 : fitRange 11 1 3 c1113 110 10 = true := by decide +kernel
theorem actual1113at120 : fitRange 11 1 3 c1113 120 10 = true := by decide +kernel
theorem actual1113at130 : fitRange 11 1 3 c1113 130 10 = true := by decide +kernel
theorem actual1113at140 : fitRange 11 1 3 c1113 140 10 = true := by decide +kernel
theorem actual1113at150 : fitRange 11 1 3 c1113 150 10 = true := by decide +kernel
theorem actual1113at160 : fitRange 11 1 3 c1113 160 10 = true := by decide +kernel
theorem actual1113at170 : fitRange 11 1 3 c1113 170 10 = true := by decide +kernel
theorem actual1113at180 : fitRange 11 1 3 c1113 180 10 = true := by decide +kernel
theorem actual1113at190 : fitRange 11 1 3 c1113 190 10 = true := by decide +kernel
theorem actual1113at200 : fitRange 11 1 3 c1113 200 10 = true := by decide +kernel
theorem actual1113at210 : fitRange 11 1 3 c1113 210 10 = true := by decide +kernel
theorem actual1113at220 : fitRange 11 1 3 c1113 220 10 = true := by decide +kernel
theorem actual1113at230 : fitRange 11 1 3 c1113 230 10 = true := by decide +kernel
theorem actual1113at240 : fitRange 11 1 3 c1113 240 10 = true := by decide +kernel
theorem actual1113at250 : fitRange 11 1 3 c1113 250 10 = true := by decide +kernel
theorem actual1113at260 : fitRange 11 1 3 c1113 260 10 = true := by decide +kernel
theorem actual1113at270 : fitRange 11 1 3 c1113 270 10 = true := by decide +kernel
theorem actual1113at280 : fitRange 11 1 3 c1113 280 10 = true := by decide +kernel
theorem actual1113at290 : fitRange 11 1 3 c1113 290 10 = true := by decide +kernel
theorem actual1113at300 : fitRange 11 1 3 c1113 300 10 = true := by decide +kernel
theorem actual1113at310 : fitRange 11 1 3 c1113 310 10 = true := by decide +kernel

theorem fitted1113 : Fitted 11 1 3 c1113 := by
  have h : central 11 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at0 actual1113at10) (fit_append (x:=10) (y:=10) actual1113at20 actual1113at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at40 actual1113at50) (fit_append (x:=10) (y:=10) actual1113at60 actual1113at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at80 actual1113at90) (fit_append (x:=10) (y:=10) actual1113at100 actual1113at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at120 actual1113at130) (fit_append (x:=10) (y:=10) actual1113at140 actual1113at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at160 actual1113at170) (fit_append (x:=10) (y:=10) actual1113at180 actual1113at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at200 actual1113at210) (fit_append (x:=10) (y:=10) actual1113at220 actual1113at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at240 actual1113at250) (fit_append (x:=10) (y:=10) actual1113at260 actual1113at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1113at280 actual1113at290) (fit_append (x:=10) (y:=10) actual1113at300 actual1113at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1113
