import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1123

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1123at0 : fitRange 11 2 3 c1123 0 10 = true := by decide +kernel
theorem actual1123at10 : fitRange 11 2 3 c1123 10 10 = true := by decide +kernel
theorem actual1123at20 : fitRange 11 2 3 c1123 20 10 = true := by decide +kernel
theorem actual1123at30 : fitRange 11 2 3 c1123 30 10 = true := by decide +kernel
theorem actual1123at40 : fitRange 11 2 3 c1123 40 10 = true := by decide +kernel
theorem actual1123at50 : fitRange 11 2 3 c1123 50 10 = true := by decide +kernel
theorem actual1123at60 : fitRange 11 2 3 c1123 60 10 = true := by decide +kernel
theorem actual1123at70 : fitRange 11 2 3 c1123 70 10 = true := by decide +kernel
theorem actual1123at80 : fitRange 11 2 3 c1123 80 10 = true := by decide +kernel
theorem actual1123at90 : fitRange 11 2 3 c1123 90 10 = true := by decide +kernel
theorem actual1123at100 : fitRange 11 2 3 c1123 100 10 = true := by decide +kernel
theorem actual1123at110 : fitRange 11 2 3 c1123 110 10 = true := by decide +kernel
theorem actual1123at120 : fitRange 11 2 3 c1123 120 10 = true := by decide +kernel
theorem actual1123at130 : fitRange 11 2 3 c1123 130 10 = true := by decide +kernel
theorem actual1123at140 : fitRange 11 2 3 c1123 140 10 = true := by decide +kernel
theorem actual1123at150 : fitRange 11 2 3 c1123 150 10 = true := by decide +kernel
theorem actual1123at160 : fitRange 11 2 3 c1123 160 10 = true := by decide +kernel
theorem actual1123at170 : fitRange 11 2 3 c1123 170 10 = true := by decide +kernel
theorem actual1123at180 : fitRange 11 2 3 c1123 180 10 = true := by decide +kernel
theorem actual1123at190 : fitRange 11 2 3 c1123 190 10 = true := by decide +kernel
theorem actual1123at200 : fitRange 11 2 3 c1123 200 10 = true := by decide +kernel
theorem actual1123at210 : fitRange 11 2 3 c1123 210 10 = true := by decide +kernel
theorem actual1123at220 : fitRange 11 2 3 c1123 220 10 = true := by decide +kernel
theorem actual1123at230 : fitRange 11 2 3 c1123 230 10 = true := by decide +kernel
theorem actual1123at240 : fitRange 11 2 3 c1123 240 10 = true := by decide +kernel
theorem actual1123at250 : fitRange 11 2 3 c1123 250 10 = true := by decide +kernel
theorem actual1123at260 : fitRange 11 2 3 c1123 260 10 = true := by decide +kernel
theorem actual1123at270 : fitRange 11 2 3 c1123 270 10 = true := by decide +kernel
theorem actual1123at280 : fitRange 11 2 3 c1123 280 10 = true := by decide +kernel
theorem actual1123at290 : fitRange 11 2 3 c1123 290 10 = true := by decide +kernel
theorem actual1123at300 : fitRange 11 2 3 c1123 300 10 = true := by decide +kernel
theorem actual1123at310 : fitRange 11 2 3 c1123 310 10 = true := by decide +kernel

theorem fitted1123 : Fitted 11 2 3 c1123 := by
  have h : central 11 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=160) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at0 actual1123at10) (fit_append (x:=10) (y:=10) actual1123at20 actual1123at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at40 actual1123at50) (fit_append (x:=10) (y:=10) actual1123at60 actual1123at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at80 actual1123at90) (fit_append (x:=10) (y:=10) actual1123at100 actual1123at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at120 actual1123at130) (fit_append (x:=10) (y:=10) actual1123at140 actual1123at150)))) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at160 actual1123at170) (fit_append (x:=10) (y:=10) actual1123at180 actual1123at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at200 actual1123at210) (fit_append (x:=10) (y:=10) actual1123at220 actual1123at230))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at240 actual1123at250) (fit_append (x:=10) (y:=10) actual1123at260 actual1123at270)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1123at280 actual1123at290) (fit_append (x:=10) (y:=10) actual1123at300 actual1123at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1123
