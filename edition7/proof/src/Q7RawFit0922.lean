import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0922

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0922at0 : fitRange 9 2 2 c0922 0 10 = true := by decide +kernel
theorem actual0922at10 : fitRange 9 2 2 c0922 10 10 = true := by decide +kernel
theorem actual0922at20 : fitRange 9 2 2 c0922 20 10 = true := by decide +kernel
theorem actual0922at30 : fitRange 9 2 2 c0922 30 10 = true := by decide +kernel
theorem actual0922at40 : fitRange 9 2 2 c0922 40 10 = true := by decide +kernel
theorem actual0922at50 : fitRange 9 2 2 c0922 50 10 = true := by decide +kernel
theorem actual0922at60 : fitRange 9 2 2 c0922 60 10 = true := by decide +kernel
theorem actual0922at70 : fitRange 9 2 2 c0922 70 10 = true := by decide +kernel
theorem actual0922at80 : fitRange 9 2 2 c0922 80 10 = true := by decide +kernel
theorem actual0922at90 : fitRange 9 2 2 c0922 90 10 = true := by decide +kernel
theorem actual0922at100 : fitRange 9 2 2 c0922 100 10 = true := by decide +kernel
theorem actual0922at110 : fitRange 9 2 2 c0922 110 10 = true := by decide +kernel
theorem actual0922at120 : fitRange 9 2 2 c0922 120 10 = true := by decide +kernel
theorem actual0922at130 : fitRange 9 2 2 c0922 130 10 = true := by decide +kernel
theorem actual0922at140 : fitRange 9 2 2 c0922 140 10 = true := by decide +kernel
theorem actual0922at150 : fitRange 9 2 2 c0922 150 10 = true := by decide +kernel
theorem actual0922at160 : fitRange 9 2 2 c0922 160 10 = true := by decide +kernel
theorem actual0922at170 : fitRange 9 2 2 c0922 170 10 = true := by decide +kernel
theorem actual0922at180 : fitRange 9 2 2 c0922 180 10 = true := by decide +kernel
theorem actual0922at190 : fitRange 9 2 2 c0922 190 10 = true := by decide +kernel
theorem actual0922at200 : fitRange 9 2 2 c0922 200 10 = true := by decide +kernel
theorem actual0922at210 : fitRange 9 2 2 c0922 210 10 = true := by decide +kernel
theorem actual0922at220 : fitRange 9 2 2 c0922 220 10 = true := by decide +kernel
theorem actual0922at230 : fitRange 9 2 2 c0922 230 10 = true := by decide +kernel
theorem actual0922at240 : fitRange 9 2 2 c0922 240 10 = true := by decide +kernel
theorem actual0922at250 : fitRange 9 2 2 c0922 250 10 = true := by decide +kernel
theorem actual0922at260 : fitRange 9 2 2 c0922 260 10 = true := by decide +kernel
theorem actual0922at270 : fitRange 9 2 2 c0922 270 10 = true := by decide +kernel
theorem actual0922at280 : fitRange 9 2 2 c0922 280 10 = true := by decide +kernel
theorem actual0922at290 : fitRange 9 2 2 c0922 290 10 = true := by decide +kernel
theorem actual0922at300 : fitRange 9 2 2 c0922 300 10 = true := by decide +kernel
theorem actual0922at310 : fitRange 9 2 2 c0922 310 2 = true := by decide +kernel

theorem fitted0922 : Fitted 9 2 2 c0922 := by
  have h : central 9 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at0 actual0922at10) (fit_append (x:=10) (y:=10) actual0922at20 actual0922at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at40 actual0922at50) (fit_append (x:=10) (y:=10) actual0922at60 actual0922at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at80 actual0922at90) (fit_append (x:=10) (y:=10) actual0922at100 actual0922at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at120 actual0922at130) (fit_append (x:=10) (y:=10) actual0922at140 actual0922at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at160 actual0922at170) (fit_append (x:=10) (y:=10) actual0922at180 actual0922at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at200 actual0922at210) (fit_append (x:=10) (y:=10) actual0922at220 actual0922at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0922at240 actual0922at250) (fit_append (x:=10) (y:=10) actual0922at260 actual0922at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0922at280 actual0922at290) (fit_append (x:=10) (y:=2) actual0922at300 actual0922at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0922
