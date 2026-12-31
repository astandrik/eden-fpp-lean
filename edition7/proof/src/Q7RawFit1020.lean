import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1020

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1020at0 : fitRange 10 2 0 c1020 0 10 = true := by decide +kernel
theorem actual1020at10 : fitRange 10 2 0 c1020 10 10 = true := by decide +kernel
theorem actual1020at20 : fitRange 10 2 0 c1020 20 10 = true := by decide +kernel
theorem actual1020at30 : fitRange 10 2 0 c1020 30 10 = true := by decide +kernel
theorem actual1020at40 : fitRange 10 2 0 c1020 40 10 = true := by decide +kernel
theorem actual1020at50 : fitRange 10 2 0 c1020 50 10 = true := by decide +kernel
theorem actual1020at60 : fitRange 10 2 0 c1020 60 10 = true := by decide +kernel
theorem actual1020at70 : fitRange 10 2 0 c1020 70 10 = true := by decide +kernel
theorem actual1020at80 : fitRange 10 2 0 c1020 80 10 = true := by decide +kernel
theorem actual1020at90 : fitRange 10 2 0 c1020 90 10 = true := by decide +kernel
theorem actual1020at100 : fitRange 10 2 0 c1020 100 10 = true := by decide +kernel
theorem actual1020at110 : fitRange 10 2 0 c1020 110 10 = true := by decide +kernel
theorem actual1020at120 : fitRange 10 2 0 c1020 120 10 = true := by decide +kernel
theorem actual1020at130 : fitRange 10 2 0 c1020 130 10 = true := by decide +kernel
theorem actual1020at140 : fitRange 10 2 0 c1020 140 10 = true := by decide +kernel
theorem actual1020at150 : fitRange 10 2 0 c1020 150 10 = true := by decide +kernel
theorem actual1020at160 : fitRange 10 2 0 c1020 160 10 = true := by decide +kernel
theorem actual1020at170 : fitRange 10 2 0 c1020 170 10 = true := by decide +kernel
theorem actual1020at180 : fitRange 10 2 0 c1020 180 10 = true := by decide +kernel
theorem actual1020at190 : fitRange 10 2 0 c1020 190 10 = true := by decide +kernel
theorem actual1020at200 : fitRange 10 2 0 c1020 200 10 = true := by decide +kernel
theorem actual1020at210 : fitRange 10 2 0 c1020 210 10 = true := by decide +kernel
theorem actual1020at220 : fitRange 10 2 0 c1020 220 10 = true := by decide +kernel
theorem actual1020at230 : fitRange 10 2 0 c1020 230 10 = true := by decide +kernel
theorem actual1020at240 : fitRange 10 2 0 c1020 240 10 = true := by decide +kernel
theorem actual1020at250 : fitRange 10 2 0 c1020 250 10 = true := by decide +kernel
theorem actual1020at260 : fitRange 10 2 0 c1020 260 10 = true := by decide +kernel
theorem actual1020at270 : fitRange 10 2 0 c1020 270 10 = true := by decide +kernel
theorem actual1020at280 : fitRange 10 2 0 c1020 280 10 = true := by decide +kernel
theorem actual1020at290 : fitRange 10 2 0 c1020 290 10 = true := by decide +kernel
theorem actual1020at300 : fitRange 10 2 0 c1020 300 10 = true := by decide +kernel
theorem actual1020at310 : fitRange 10 2 0 c1020 310 6 = true := by decide +kernel

theorem fitted1020 : Fitted 10 2 0 c1020 := by
  have h : central 10 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=156) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at0 actual1020at10) (fit_append (x:=10) (y:=10) actual1020at20 actual1020at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at40 actual1020at50) (fit_append (x:=10) (y:=10) actual1020at60 actual1020at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at80 actual1020at90) (fit_append (x:=10) (y:=10) actual1020at100 actual1020at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at120 actual1020at130) (fit_append (x:=10) (y:=10) actual1020at140 actual1020at150)))) (fit_append (x:=80) (y:=76) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at160 actual1020at170) (fit_append (x:=10) (y:=10) actual1020at180 actual1020at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at200 actual1020at210) (fit_append (x:=10) (y:=10) actual1020at220 actual1020at230))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1020at240 actual1020at250) (fit_append (x:=10) (y:=10) actual1020at260 actual1020at270)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual1020at280 actual1020at290) (fit_append (x:=10) (y:=6) actual1020at300 actual1020at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1020
