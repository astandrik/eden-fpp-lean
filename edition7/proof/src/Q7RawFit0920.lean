import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0920

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0920at0 : fitRange 9 2 0 c0920 0 10 = true := by decide +kernel
theorem actual0920at10 : fitRange 9 2 0 c0920 10 10 = true := by decide +kernel
theorem actual0920at20 : fitRange 9 2 0 c0920 20 10 = true := by decide +kernel
theorem actual0920at30 : fitRange 9 2 0 c0920 30 10 = true := by decide +kernel
theorem actual0920at40 : fitRange 9 2 0 c0920 40 10 = true := by decide +kernel
theorem actual0920at50 : fitRange 9 2 0 c0920 50 10 = true := by decide +kernel
theorem actual0920at60 : fitRange 9 2 0 c0920 60 10 = true := by decide +kernel
theorem actual0920at70 : fitRange 9 2 0 c0920 70 10 = true := by decide +kernel
theorem actual0920at80 : fitRange 9 2 0 c0920 80 10 = true := by decide +kernel
theorem actual0920at90 : fitRange 9 2 0 c0920 90 10 = true := by decide +kernel
theorem actual0920at100 : fitRange 9 2 0 c0920 100 10 = true := by decide +kernel
theorem actual0920at110 : fitRange 9 2 0 c0920 110 10 = true := by decide +kernel
theorem actual0920at120 : fitRange 9 2 0 c0920 120 10 = true := by decide +kernel
theorem actual0920at130 : fitRange 9 2 0 c0920 130 10 = true := by decide +kernel
theorem actual0920at140 : fitRange 9 2 0 c0920 140 10 = true := by decide +kernel
theorem actual0920at150 : fitRange 9 2 0 c0920 150 10 = true := by decide +kernel
theorem actual0920at160 : fitRange 9 2 0 c0920 160 10 = true := by decide +kernel
theorem actual0920at170 : fitRange 9 2 0 c0920 170 10 = true := by decide +kernel
theorem actual0920at180 : fitRange 9 2 0 c0920 180 10 = true := by decide +kernel
theorem actual0920at190 : fitRange 9 2 0 c0920 190 10 = true := by decide +kernel
theorem actual0920at200 : fitRange 9 2 0 c0920 200 10 = true := by decide +kernel
theorem actual0920at210 : fitRange 9 2 0 c0920 210 10 = true := by decide +kernel
theorem actual0920at220 : fitRange 9 2 0 c0920 220 10 = true := by decide +kernel
theorem actual0920at230 : fitRange 9 2 0 c0920 230 10 = true := by decide +kernel
theorem actual0920at240 : fitRange 9 2 0 c0920 240 10 = true := by decide +kernel
theorem actual0920at250 : fitRange 9 2 0 c0920 250 10 = true := by decide +kernel
theorem actual0920at260 : fitRange 9 2 0 c0920 260 10 = true := by decide +kernel
theorem actual0920at270 : fitRange 9 2 0 c0920 270 10 = true := by decide +kernel
theorem actual0920at280 : fitRange 9 2 0 c0920 280 10 = true := by decide +kernel
theorem actual0920at290 : fitRange 9 2 0 c0920 290 10 = true := by decide +kernel
theorem actual0920at300 : fitRange 9 2 0 c0920 300 10 = true := by decide +kernel
theorem actual0920at310 : fitRange 9 2 0 c0920 310 2 = true := by decide +kernel

theorem fitted0920 : Fitted 9 2 0 c0920 := by
  have h : central 9 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at0 actual0920at10) (fit_append (x:=10) (y:=10) actual0920at20 actual0920at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at40 actual0920at50) (fit_append (x:=10) (y:=10) actual0920at60 actual0920at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at80 actual0920at90) (fit_append (x:=10) (y:=10) actual0920at100 actual0920at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at120 actual0920at130) (fit_append (x:=10) (y:=10) actual0920at140 actual0920at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at160 actual0920at170) (fit_append (x:=10) (y:=10) actual0920at180 actual0920at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at200 actual0920at210) (fit_append (x:=10) (y:=10) actual0920at220 actual0920at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0920at240 actual0920at250) (fit_append (x:=10) (y:=10) actual0920at260 actual0920at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0920at280 actual0920at290) (fit_append (x:=10) (y:=2) actual0920at300 actual0920at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0920
