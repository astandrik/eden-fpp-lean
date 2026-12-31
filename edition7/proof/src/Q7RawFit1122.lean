import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1122

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1122at0 : fitRange 11 2 2 c1122 0 10 = true := by decide +kernel
theorem actual1122at10 : fitRange 11 2 2 c1122 10 10 = true := by decide +kernel
theorem actual1122at20 : fitRange 11 2 2 c1122 20 10 = true := by decide +kernel
theorem actual1122at30 : fitRange 11 2 2 c1122 30 10 = true := by decide +kernel
theorem actual1122at40 : fitRange 11 2 2 c1122 40 10 = true := by decide +kernel
theorem actual1122at50 : fitRange 11 2 2 c1122 50 10 = true := by decide +kernel
theorem actual1122at60 : fitRange 11 2 2 c1122 60 10 = true := by decide +kernel
theorem actual1122at70 : fitRange 11 2 2 c1122 70 10 = true := by decide +kernel
theorem actual1122at80 : fitRange 11 2 2 c1122 80 10 = true := by decide +kernel
theorem actual1122at90 : fitRange 11 2 2 c1122 90 10 = true := by decide +kernel
theorem actual1122at100 : fitRange 11 2 2 c1122 100 10 = true := by decide +kernel
theorem actual1122at110 : fitRange 11 2 2 c1122 110 10 = true := by decide +kernel
theorem actual1122at120 : fitRange 11 2 2 c1122 120 10 = true := by decide +kernel
theorem actual1122at130 : fitRange 11 2 2 c1122 130 10 = true := by decide +kernel
theorem actual1122at140 : fitRange 11 2 2 c1122 140 10 = true := by decide +kernel
theorem actual1122at150 : fitRange 11 2 2 c1122 150 10 = true := by decide +kernel
theorem actual1122at160 : fitRange 11 2 2 c1122 160 10 = true := by decide +kernel
theorem actual1122at170 : fitRange 11 2 2 c1122 170 10 = true := by decide +kernel
theorem actual1122at180 : fitRange 11 2 2 c1122 180 10 = true := by decide +kernel
theorem actual1122at190 : fitRange 11 2 2 c1122 190 10 = true := by decide +kernel
theorem actual1122at200 : fitRange 11 2 2 c1122 200 10 = true := by decide +kernel
theorem actual1122at210 : fitRange 11 2 2 c1122 210 10 = true := by decide +kernel
theorem actual1122at220 : fitRange 11 2 2 c1122 220 10 = true := by decide +kernel
theorem actual1122at230 : fitRange 11 2 2 c1122 230 10 = true := by decide +kernel
theorem actual1122at240 : fitRange 11 2 2 c1122 240 10 = true := by decide +kernel
theorem actual1122at250 : fitRange 11 2 2 c1122 250 10 = true := by decide +kernel
theorem actual1122at260 : fitRange 11 2 2 c1122 260 10 = true := by decide +kernel
theorem actual1122at270 : fitRange 11 2 2 c1122 270 10 = true := by decide +kernel
theorem actual1122at280 : fitRange 11 2 2 c1122 280 10 = true := by decide +kernel
theorem actual1122at290 : fitRange 11 2 2 c1122 290 10 = true := by decide +kernel
theorem actual1122at300 : fitRange 11 2 2 c1122 300 10 = true := by decide +kernel
theorem actual1122at310 : fitRange 11 2 2 c1122 310 10 = true := by decide +kernel

theorem fitted1122 : Fitted 11 2 2 c1122 := by
  have h : central 11 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at0 actual1122at10) (fit_append (x:=10) (y:=10) actual1122at20 actual1122at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at40 actual1122at50) (fit_append (x:=10) (y:=10) actual1122at60 actual1122at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at80 actual1122at90) (fit_append (x:=10) (y:=10) actual1122at100 actual1122at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at120 actual1122at130) (fit_append (x:=10) (y:=10) actual1122at140 actual1122at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at160 actual1122at170) (fit_append (x:=10) (y:=10) actual1122at180 actual1122at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at200 actual1122at210) (fit_append (x:=10) (y:=10) actual1122at220 actual1122at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at240 actual1122at250) (fit_append (x:=10) (y:=10) actual1122at260 actual1122at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1122at280 actual1122at290) (fit_append (x:=10) (y:=10) actual1122at300 actual1122at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1122
