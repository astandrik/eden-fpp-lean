import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1103

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1103at0 : fitRange 11 0 3 c1103 0 10 = true := by decide +kernel
theorem actual1103at10 : fitRange 11 0 3 c1103 10 10 = true := by decide +kernel
theorem actual1103at20 : fitRange 11 0 3 c1103 20 10 = true := by decide +kernel
theorem actual1103at30 : fitRange 11 0 3 c1103 30 10 = true := by decide +kernel
theorem actual1103at40 : fitRange 11 0 3 c1103 40 10 = true := by decide +kernel
theorem actual1103at50 : fitRange 11 0 3 c1103 50 10 = true := by decide +kernel
theorem actual1103at60 : fitRange 11 0 3 c1103 60 10 = true := by decide +kernel
theorem actual1103at70 : fitRange 11 0 3 c1103 70 10 = true := by decide +kernel
theorem actual1103at80 : fitRange 11 0 3 c1103 80 10 = true := by decide +kernel
theorem actual1103at90 : fitRange 11 0 3 c1103 90 10 = true := by decide +kernel
theorem actual1103at100 : fitRange 11 0 3 c1103 100 10 = true := by decide +kernel
theorem actual1103at110 : fitRange 11 0 3 c1103 110 10 = true := by decide +kernel
theorem actual1103at120 : fitRange 11 0 3 c1103 120 10 = true := by decide +kernel
theorem actual1103at130 : fitRange 11 0 3 c1103 130 10 = true := by decide +kernel
theorem actual1103at140 : fitRange 11 0 3 c1103 140 10 = true := by decide +kernel
theorem actual1103at150 : fitRange 11 0 3 c1103 150 10 = true := by decide +kernel
theorem actual1103at160 : fitRange 11 0 3 c1103 160 10 = true := by decide +kernel
theorem actual1103at170 : fitRange 11 0 3 c1103 170 10 = true := by decide +kernel
theorem actual1103at180 : fitRange 11 0 3 c1103 180 10 = true := by decide +kernel
theorem actual1103at190 : fitRange 11 0 3 c1103 190 10 = true := by decide +kernel
theorem actual1103at200 : fitRange 11 0 3 c1103 200 10 = true := by decide +kernel
theorem actual1103at210 : fitRange 11 0 3 c1103 210 10 = true := by decide +kernel
theorem actual1103at220 : fitRange 11 0 3 c1103 220 10 = true := by decide +kernel
theorem actual1103at230 : fitRange 11 0 3 c1103 230 10 = true := by decide +kernel
theorem actual1103at240 : fitRange 11 0 3 c1103 240 10 = true := by decide +kernel
theorem actual1103at250 : fitRange 11 0 3 c1103 250 10 = true := by decide +kernel
theorem actual1103at260 : fitRange 11 0 3 c1103 260 10 = true := by decide +kernel
theorem actual1103at270 : fitRange 11 0 3 c1103 270 10 = true := by decide +kernel
theorem actual1103at280 : fitRange 11 0 3 c1103 280 10 = true := by decide +kernel
theorem actual1103at290 : fitRange 11 0 3 c1103 290 10 = true := by decide +kernel
theorem actual1103at300 : fitRange 11 0 3 c1103 300 10 = true := by decide +kernel
theorem actual1103at310 : fitRange 11 0 3 c1103 310 10 = true := by decide +kernel

theorem fitted1103 : Fitted 11 0 3 c1103 := by
  have h : central 11 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at0 actual1103at10) (fit_append (x:=10) (y:=10) actual1103at20 actual1103at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at40 actual1103at50) (fit_append (x:=10) (y:=10) actual1103at60 actual1103at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at80 actual1103at90) (fit_append (x:=10) (y:=10) actual1103at100 actual1103at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at120 actual1103at130) (fit_append (x:=10) (y:=10) actual1103at140 actual1103at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at160 actual1103at170) (fit_append (x:=10) (y:=10) actual1103at180 actual1103at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at200 actual1103at210) (fit_append (x:=10) (y:=10) actual1103at220 actual1103at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at240 actual1103at250) (fit_append (x:=10) (y:=10) actual1103at260 actual1103at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1103at280 actual1103at290) (fit_append (x:=10) (y:=10) actual1103at300 actual1103at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1103
