import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0930

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0930at0 : fitRange 9 3 0 c0930 0 10 = true := by decide +kernel
theorem actual0930at10 : fitRange 9 3 0 c0930 10 10 = true := by decide +kernel
theorem actual0930at20 : fitRange 9 3 0 c0930 20 10 = true := by decide +kernel
theorem actual0930at30 : fitRange 9 3 0 c0930 30 10 = true := by decide +kernel
theorem actual0930at40 : fitRange 9 3 0 c0930 40 10 = true := by decide +kernel
theorem actual0930at50 : fitRange 9 3 0 c0930 50 10 = true := by decide +kernel
theorem actual0930at60 : fitRange 9 3 0 c0930 60 10 = true := by decide +kernel
theorem actual0930at70 : fitRange 9 3 0 c0930 70 10 = true := by decide +kernel
theorem actual0930at80 : fitRange 9 3 0 c0930 80 10 = true := by decide +kernel
theorem actual0930at90 : fitRange 9 3 0 c0930 90 10 = true := by decide +kernel
theorem actual0930at100 : fitRange 9 3 0 c0930 100 10 = true := by decide +kernel
theorem actual0930at110 : fitRange 9 3 0 c0930 110 10 = true := by decide +kernel
theorem actual0930at120 : fitRange 9 3 0 c0930 120 10 = true := by decide +kernel
theorem actual0930at130 : fitRange 9 3 0 c0930 130 10 = true := by decide +kernel
theorem actual0930at140 : fitRange 9 3 0 c0930 140 10 = true := by decide +kernel
theorem actual0930at150 : fitRange 9 3 0 c0930 150 10 = true := by decide +kernel
theorem actual0930at160 : fitRange 9 3 0 c0930 160 10 = true := by decide +kernel
theorem actual0930at170 : fitRange 9 3 0 c0930 170 10 = true := by decide +kernel
theorem actual0930at180 : fitRange 9 3 0 c0930 180 10 = true := by decide +kernel
theorem actual0930at190 : fitRange 9 3 0 c0930 190 10 = true := by decide +kernel
theorem actual0930at200 : fitRange 9 3 0 c0930 200 10 = true := by decide +kernel
theorem actual0930at210 : fitRange 9 3 0 c0930 210 10 = true := by decide +kernel
theorem actual0930at220 : fitRange 9 3 0 c0930 220 10 = true := by decide +kernel
theorem actual0930at230 : fitRange 9 3 0 c0930 230 10 = true := by decide +kernel
theorem actual0930at240 : fitRange 9 3 0 c0930 240 10 = true := by decide +kernel
theorem actual0930at250 : fitRange 9 3 0 c0930 250 10 = true := by decide +kernel
theorem actual0930at260 : fitRange 9 3 0 c0930 260 10 = true := by decide +kernel
theorem actual0930at270 : fitRange 9 3 0 c0930 270 10 = true := by decide +kernel
theorem actual0930at280 : fitRange 9 3 0 c0930 280 10 = true := by decide +kernel
theorem actual0930at290 : fitRange 9 3 0 c0930 290 10 = true := by decide +kernel
theorem actual0930at300 : fitRange 9 3 0 c0930 300 10 = true := by decide +kernel
theorem actual0930at310 : fitRange 9 3 0 c0930 310 2 = true := by decide +kernel

theorem fitted0930 : Fitted 9 3 0 c0930 := by
  have h : central 9 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at0 actual0930at10) (fit_append (x:=10) (y:=10) actual0930at20 actual0930at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at40 actual0930at50) (fit_append (x:=10) (y:=10) actual0930at60 actual0930at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at80 actual0930at90) (fit_append (x:=10) (y:=10) actual0930at100 actual0930at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at120 actual0930at130) (fit_append (x:=10) (y:=10) actual0930at140 actual0930at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at160 actual0930at170) (fit_append (x:=10) (y:=10) actual0930at180 actual0930at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at200 actual0930at210) (fit_append (x:=10) (y:=10) actual0930at220 actual0930at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0930at240 actual0930at250) (fit_append (x:=10) (y:=10) actual0930at260 actual0930at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0930at280 actual0930at290) (fit_append (x:=10) (y:=2) actual0930at300 actual0930at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0930
