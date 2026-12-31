import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0911

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0911at0 : fitRange 9 1 1 c0911 0 10 = true := by decide +kernel
theorem actual0911at10 : fitRange 9 1 1 c0911 10 10 = true := by decide +kernel
theorem actual0911at20 : fitRange 9 1 1 c0911 20 10 = true := by decide +kernel
theorem actual0911at30 : fitRange 9 1 1 c0911 30 10 = true := by decide +kernel
theorem actual0911at40 : fitRange 9 1 1 c0911 40 10 = true := by decide +kernel
theorem actual0911at50 : fitRange 9 1 1 c0911 50 10 = true := by decide +kernel
theorem actual0911at60 : fitRange 9 1 1 c0911 60 10 = true := by decide +kernel
theorem actual0911at70 : fitRange 9 1 1 c0911 70 10 = true := by decide +kernel
theorem actual0911at80 : fitRange 9 1 1 c0911 80 10 = true := by decide +kernel
theorem actual0911at90 : fitRange 9 1 1 c0911 90 10 = true := by decide +kernel
theorem actual0911at100 : fitRange 9 1 1 c0911 100 10 = true := by decide +kernel
theorem actual0911at110 : fitRange 9 1 1 c0911 110 10 = true := by decide +kernel
theorem actual0911at120 : fitRange 9 1 1 c0911 120 10 = true := by decide +kernel
theorem actual0911at130 : fitRange 9 1 1 c0911 130 10 = true := by decide +kernel
theorem actual0911at140 : fitRange 9 1 1 c0911 140 10 = true := by decide +kernel
theorem actual0911at150 : fitRange 9 1 1 c0911 150 10 = true := by decide +kernel
theorem actual0911at160 : fitRange 9 1 1 c0911 160 10 = true := by decide +kernel
theorem actual0911at170 : fitRange 9 1 1 c0911 170 10 = true := by decide +kernel
theorem actual0911at180 : fitRange 9 1 1 c0911 180 10 = true := by decide +kernel
theorem actual0911at190 : fitRange 9 1 1 c0911 190 10 = true := by decide +kernel
theorem actual0911at200 : fitRange 9 1 1 c0911 200 10 = true := by decide +kernel
theorem actual0911at210 : fitRange 9 1 1 c0911 210 10 = true := by decide +kernel
theorem actual0911at220 : fitRange 9 1 1 c0911 220 10 = true := by decide +kernel
theorem actual0911at230 : fitRange 9 1 1 c0911 230 10 = true := by decide +kernel
theorem actual0911at240 : fitRange 9 1 1 c0911 240 10 = true := by decide +kernel
theorem actual0911at250 : fitRange 9 1 1 c0911 250 10 = true := by decide +kernel
theorem actual0911at260 : fitRange 9 1 1 c0911 260 10 = true := by decide +kernel
theorem actual0911at270 : fitRange 9 1 1 c0911 270 10 = true := by decide +kernel
theorem actual0911at280 : fitRange 9 1 1 c0911 280 10 = true := by decide +kernel
theorem actual0911at290 : fitRange 9 1 1 c0911 290 10 = true := by decide +kernel
theorem actual0911at300 : fitRange 9 1 1 c0911 300 10 = true := by decide +kernel
theorem actual0911at310 : fitRange 9 1 1 c0911 310 2 = true := by decide +kernel

theorem fitted0911 : Fitted 9 1 1 c0911 := by
  have h : central 9 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at0 actual0911at10) (fit_append (x:=10) (y:=10) actual0911at20 actual0911at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at40 actual0911at50) (fit_append (x:=10) (y:=10) actual0911at60 actual0911at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at80 actual0911at90) (fit_append (x:=10) (y:=10) actual0911at100 actual0911at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at120 actual0911at130) (fit_append (x:=10) (y:=10) actual0911at140 actual0911at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at160 actual0911at170) (fit_append (x:=10) (y:=10) actual0911at180 actual0911at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at200 actual0911at210) (fit_append (x:=10) (y:=10) actual0911at220 actual0911at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0911at240 actual0911at250) (fit_append (x:=10) (y:=10) actual0911at260 actual0911at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0911at280 actual0911at290) (fit_append (x:=10) (y:=2) actual0911at300 actual0911at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0911
