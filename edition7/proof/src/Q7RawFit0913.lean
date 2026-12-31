import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0913

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0913at0 : fitRange 9 1 3 c0913 0 10 = true := by decide +kernel
theorem actual0913at10 : fitRange 9 1 3 c0913 10 10 = true := by decide +kernel
theorem actual0913at20 : fitRange 9 1 3 c0913 20 10 = true := by decide +kernel
theorem actual0913at30 : fitRange 9 1 3 c0913 30 10 = true := by decide +kernel
theorem actual0913at40 : fitRange 9 1 3 c0913 40 10 = true := by decide +kernel
theorem actual0913at50 : fitRange 9 1 3 c0913 50 10 = true := by decide +kernel
theorem actual0913at60 : fitRange 9 1 3 c0913 60 10 = true := by decide +kernel
theorem actual0913at70 : fitRange 9 1 3 c0913 70 10 = true := by decide +kernel
theorem actual0913at80 : fitRange 9 1 3 c0913 80 10 = true := by decide +kernel
theorem actual0913at90 : fitRange 9 1 3 c0913 90 10 = true := by decide +kernel
theorem actual0913at100 : fitRange 9 1 3 c0913 100 10 = true := by decide +kernel
theorem actual0913at110 : fitRange 9 1 3 c0913 110 10 = true := by decide +kernel
theorem actual0913at120 : fitRange 9 1 3 c0913 120 10 = true := by decide +kernel
theorem actual0913at130 : fitRange 9 1 3 c0913 130 10 = true := by decide +kernel
theorem actual0913at140 : fitRange 9 1 3 c0913 140 10 = true := by decide +kernel
theorem actual0913at150 : fitRange 9 1 3 c0913 150 10 = true := by decide +kernel
theorem actual0913at160 : fitRange 9 1 3 c0913 160 10 = true := by decide +kernel
theorem actual0913at170 : fitRange 9 1 3 c0913 170 10 = true := by decide +kernel
theorem actual0913at180 : fitRange 9 1 3 c0913 180 10 = true := by decide +kernel
theorem actual0913at190 : fitRange 9 1 3 c0913 190 10 = true := by decide +kernel
theorem actual0913at200 : fitRange 9 1 3 c0913 200 10 = true := by decide +kernel
theorem actual0913at210 : fitRange 9 1 3 c0913 210 10 = true := by decide +kernel
theorem actual0913at220 : fitRange 9 1 3 c0913 220 10 = true := by decide +kernel
theorem actual0913at230 : fitRange 9 1 3 c0913 230 10 = true := by decide +kernel
theorem actual0913at240 : fitRange 9 1 3 c0913 240 10 = true := by decide +kernel
theorem actual0913at250 : fitRange 9 1 3 c0913 250 10 = true := by decide +kernel
theorem actual0913at260 : fitRange 9 1 3 c0913 260 10 = true := by decide +kernel
theorem actual0913at270 : fitRange 9 1 3 c0913 270 10 = true := by decide +kernel
theorem actual0913at280 : fitRange 9 1 3 c0913 280 10 = true := by decide +kernel
theorem actual0913at290 : fitRange 9 1 3 c0913 290 10 = true := by decide +kernel
theorem actual0913at300 : fitRange 9 1 3 c0913 300 10 = true := by decide +kernel
theorem actual0913at310 : fitRange 9 1 3 c0913 310 2 = true := by decide +kernel

theorem fitted0913 : Fitted 9 1 3 c0913 := by
  have h : central 9 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at0 actual0913at10) (fit_append (x:=10) (y:=10) actual0913at20 actual0913at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at40 actual0913at50) (fit_append (x:=10) (y:=10) actual0913at60 actual0913at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at80 actual0913at90) (fit_append (x:=10) (y:=10) actual0913at100 actual0913at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at120 actual0913at130) (fit_append (x:=10) (y:=10) actual0913at140 actual0913at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at160 actual0913at170) (fit_append (x:=10) (y:=10) actual0913at180 actual0913at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at200 actual0913at210) (fit_append (x:=10) (y:=10) actual0913at220 actual0913at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0913at240 actual0913at250) (fit_append (x:=10) (y:=10) actual0913at260 actual0913at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0913at280 actual0913at290) (fit_append (x:=10) (y:=2) actual0913at300 actual0913at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0913
