import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0931

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0931at0 : fitRange 9 3 1 c0931 0 10 = true := by decide +kernel
theorem actual0931at10 : fitRange 9 3 1 c0931 10 10 = true := by decide +kernel
theorem actual0931at20 : fitRange 9 3 1 c0931 20 10 = true := by decide +kernel
theorem actual0931at30 : fitRange 9 3 1 c0931 30 10 = true := by decide +kernel
theorem actual0931at40 : fitRange 9 3 1 c0931 40 10 = true := by decide +kernel
theorem actual0931at50 : fitRange 9 3 1 c0931 50 10 = true := by decide +kernel
theorem actual0931at60 : fitRange 9 3 1 c0931 60 10 = true := by decide +kernel
theorem actual0931at70 : fitRange 9 3 1 c0931 70 10 = true := by decide +kernel
theorem actual0931at80 : fitRange 9 3 1 c0931 80 10 = true := by decide +kernel
theorem actual0931at90 : fitRange 9 3 1 c0931 90 10 = true := by decide +kernel
theorem actual0931at100 : fitRange 9 3 1 c0931 100 10 = true := by decide +kernel
theorem actual0931at110 : fitRange 9 3 1 c0931 110 10 = true := by decide +kernel
theorem actual0931at120 : fitRange 9 3 1 c0931 120 10 = true := by decide +kernel
theorem actual0931at130 : fitRange 9 3 1 c0931 130 10 = true := by decide +kernel
theorem actual0931at140 : fitRange 9 3 1 c0931 140 10 = true := by decide +kernel
theorem actual0931at150 : fitRange 9 3 1 c0931 150 10 = true := by decide +kernel
theorem actual0931at160 : fitRange 9 3 1 c0931 160 10 = true := by decide +kernel
theorem actual0931at170 : fitRange 9 3 1 c0931 170 10 = true := by decide +kernel
theorem actual0931at180 : fitRange 9 3 1 c0931 180 10 = true := by decide +kernel
theorem actual0931at190 : fitRange 9 3 1 c0931 190 10 = true := by decide +kernel
theorem actual0931at200 : fitRange 9 3 1 c0931 200 10 = true := by decide +kernel
theorem actual0931at210 : fitRange 9 3 1 c0931 210 10 = true := by decide +kernel
theorem actual0931at220 : fitRange 9 3 1 c0931 220 10 = true := by decide +kernel
theorem actual0931at230 : fitRange 9 3 1 c0931 230 10 = true := by decide +kernel
theorem actual0931at240 : fitRange 9 3 1 c0931 240 10 = true := by decide +kernel
theorem actual0931at250 : fitRange 9 3 1 c0931 250 10 = true := by decide +kernel
theorem actual0931at260 : fitRange 9 3 1 c0931 260 10 = true := by decide +kernel
theorem actual0931at270 : fitRange 9 3 1 c0931 270 10 = true := by decide +kernel
theorem actual0931at280 : fitRange 9 3 1 c0931 280 10 = true := by decide +kernel
theorem actual0931at290 : fitRange 9 3 1 c0931 290 10 = true := by decide +kernel
theorem actual0931at300 : fitRange 9 3 1 c0931 300 10 = true := by decide +kernel
theorem actual0931at310 : fitRange 9 3 1 c0931 310 2 = true := by decide +kernel

theorem fitted0931 : Fitted 9 3 1 c0931 := by
  have h : central 9 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at0 actual0931at10) (fit_append (x:=10) (y:=10) actual0931at20 actual0931at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at40 actual0931at50) (fit_append (x:=10) (y:=10) actual0931at60 actual0931at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at80 actual0931at90) (fit_append (x:=10) (y:=10) actual0931at100 actual0931at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at120 actual0931at130) (fit_append (x:=10) (y:=10) actual0931at140 actual0931at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at160 actual0931at170) (fit_append (x:=10) (y:=10) actual0931at180 actual0931at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at200 actual0931at210) (fit_append (x:=10) (y:=10) actual0931at220 actual0931at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0931at240 actual0931at250) (fit_append (x:=10) (y:=10) actual0931at260 actual0931at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0931at280 actual0931at290) (fit_append (x:=10) (y:=2) actual0931at300 actual0931at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0931
