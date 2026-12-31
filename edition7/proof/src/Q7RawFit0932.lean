import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0932

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0932at0 : fitRange 9 3 2 c0932 0 10 = true := by decide +kernel
theorem actual0932at10 : fitRange 9 3 2 c0932 10 10 = true := by decide +kernel
theorem actual0932at20 : fitRange 9 3 2 c0932 20 10 = true := by decide +kernel
theorem actual0932at30 : fitRange 9 3 2 c0932 30 10 = true := by decide +kernel
theorem actual0932at40 : fitRange 9 3 2 c0932 40 10 = true := by decide +kernel
theorem actual0932at50 : fitRange 9 3 2 c0932 50 10 = true := by decide +kernel
theorem actual0932at60 : fitRange 9 3 2 c0932 60 10 = true := by decide +kernel
theorem actual0932at70 : fitRange 9 3 2 c0932 70 10 = true := by decide +kernel
theorem actual0932at80 : fitRange 9 3 2 c0932 80 10 = true := by decide +kernel
theorem actual0932at90 : fitRange 9 3 2 c0932 90 10 = true := by decide +kernel
theorem actual0932at100 : fitRange 9 3 2 c0932 100 10 = true := by decide +kernel
theorem actual0932at110 : fitRange 9 3 2 c0932 110 10 = true := by decide +kernel
theorem actual0932at120 : fitRange 9 3 2 c0932 120 10 = true := by decide +kernel
theorem actual0932at130 : fitRange 9 3 2 c0932 130 10 = true := by decide +kernel
theorem actual0932at140 : fitRange 9 3 2 c0932 140 10 = true := by decide +kernel
theorem actual0932at150 : fitRange 9 3 2 c0932 150 10 = true := by decide +kernel
theorem actual0932at160 : fitRange 9 3 2 c0932 160 10 = true := by decide +kernel
theorem actual0932at170 : fitRange 9 3 2 c0932 170 10 = true := by decide +kernel
theorem actual0932at180 : fitRange 9 3 2 c0932 180 10 = true := by decide +kernel
theorem actual0932at190 : fitRange 9 3 2 c0932 190 10 = true := by decide +kernel
theorem actual0932at200 : fitRange 9 3 2 c0932 200 10 = true := by decide +kernel
theorem actual0932at210 : fitRange 9 3 2 c0932 210 10 = true := by decide +kernel
theorem actual0932at220 : fitRange 9 3 2 c0932 220 10 = true := by decide +kernel
theorem actual0932at230 : fitRange 9 3 2 c0932 230 10 = true := by decide +kernel
theorem actual0932at240 : fitRange 9 3 2 c0932 240 10 = true := by decide +kernel
theorem actual0932at250 : fitRange 9 3 2 c0932 250 10 = true := by decide +kernel
theorem actual0932at260 : fitRange 9 3 2 c0932 260 10 = true := by decide +kernel
theorem actual0932at270 : fitRange 9 3 2 c0932 270 10 = true := by decide +kernel
theorem actual0932at280 : fitRange 9 3 2 c0932 280 10 = true := by decide +kernel
theorem actual0932at290 : fitRange 9 3 2 c0932 290 10 = true := by decide +kernel
theorem actual0932at300 : fitRange 9 3 2 c0932 300 10 = true := by decide +kernel
theorem actual0932at310 : fitRange 9 3 2 c0932 310 2 = true := by decide +kernel

theorem fitted0932 : Fitted 9 3 2 c0932 := by
  have h : central 9 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at0 actual0932at10) (fit_append (x:=10) (y:=10) actual0932at20 actual0932at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at40 actual0932at50) (fit_append (x:=10) (y:=10) actual0932at60 actual0932at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at80 actual0932at90) (fit_append (x:=10) (y:=10) actual0932at100 actual0932at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at120 actual0932at130) (fit_append (x:=10) (y:=10) actual0932at140 actual0932at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at160 actual0932at170) (fit_append (x:=10) (y:=10) actual0932at180 actual0932at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at200 actual0932at210) (fit_append (x:=10) (y:=10) actual0932at220 actual0932at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0932at240 actual0932at250) (fit_append (x:=10) (y:=10) actual0932at260 actual0932at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0932at280 actual0932at290) (fit_append (x:=10) (y:=2) actual0932at300 actual0932at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0932
