import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0923

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0923at0 : fitRange 9 2 3 c0923 0 10 = true := by decide +kernel
theorem actual0923at10 : fitRange 9 2 3 c0923 10 10 = true := by decide +kernel
theorem actual0923at20 : fitRange 9 2 3 c0923 20 10 = true := by decide +kernel
theorem actual0923at30 : fitRange 9 2 3 c0923 30 10 = true := by decide +kernel
theorem actual0923at40 : fitRange 9 2 3 c0923 40 10 = true := by decide +kernel
theorem actual0923at50 : fitRange 9 2 3 c0923 50 10 = true := by decide +kernel
theorem actual0923at60 : fitRange 9 2 3 c0923 60 10 = true := by decide +kernel
theorem actual0923at70 : fitRange 9 2 3 c0923 70 10 = true := by decide +kernel
theorem actual0923at80 : fitRange 9 2 3 c0923 80 10 = true := by decide +kernel
theorem actual0923at90 : fitRange 9 2 3 c0923 90 10 = true := by decide +kernel
theorem actual0923at100 : fitRange 9 2 3 c0923 100 10 = true := by decide +kernel
theorem actual0923at110 : fitRange 9 2 3 c0923 110 10 = true := by decide +kernel
theorem actual0923at120 : fitRange 9 2 3 c0923 120 10 = true := by decide +kernel
theorem actual0923at130 : fitRange 9 2 3 c0923 130 10 = true := by decide +kernel
theorem actual0923at140 : fitRange 9 2 3 c0923 140 10 = true := by decide +kernel
theorem actual0923at150 : fitRange 9 2 3 c0923 150 10 = true := by decide +kernel
theorem actual0923at160 : fitRange 9 2 3 c0923 160 10 = true := by decide +kernel
theorem actual0923at170 : fitRange 9 2 3 c0923 170 10 = true := by decide +kernel
theorem actual0923at180 : fitRange 9 2 3 c0923 180 10 = true := by decide +kernel
theorem actual0923at190 : fitRange 9 2 3 c0923 190 10 = true := by decide +kernel
theorem actual0923at200 : fitRange 9 2 3 c0923 200 10 = true := by decide +kernel
theorem actual0923at210 : fitRange 9 2 3 c0923 210 10 = true := by decide +kernel
theorem actual0923at220 : fitRange 9 2 3 c0923 220 10 = true := by decide +kernel
theorem actual0923at230 : fitRange 9 2 3 c0923 230 10 = true := by decide +kernel
theorem actual0923at240 : fitRange 9 2 3 c0923 240 10 = true := by decide +kernel
theorem actual0923at250 : fitRange 9 2 3 c0923 250 10 = true := by decide +kernel
theorem actual0923at260 : fitRange 9 2 3 c0923 260 10 = true := by decide +kernel
theorem actual0923at270 : fitRange 9 2 3 c0923 270 10 = true := by decide +kernel
theorem actual0923at280 : fitRange 9 2 3 c0923 280 10 = true := by decide +kernel
theorem actual0923at290 : fitRange 9 2 3 c0923 290 10 = true := by decide +kernel
theorem actual0923at300 : fitRange 9 2 3 c0923 300 10 = true := by decide +kernel
theorem actual0923at310 : fitRange 9 2 3 c0923 310 2 = true := by decide +kernel

theorem fitted0923 : Fitted 9 2 3 c0923 := by
  have h : central 9 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at0 actual0923at10) (fit_append (x:=10) (y:=10) actual0923at20 actual0923at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at40 actual0923at50) (fit_append (x:=10) (y:=10) actual0923at60 actual0923at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at80 actual0923at90) (fit_append (x:=10) (y:=10) actual0923at100 actual0923at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at120 actual0923at130) (fit_append (x:=10) (y:=10) actual0923at140 actual0923at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at160 actual0923at170) (fit_append (x:=10) (y:=10) actual0923at180 actual0923at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at200 actual0923at210) (fit_append (x:=10) (y:=10) actual0923at220 actual0923at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0923at240 actual0923at250) (fit_append (x:=10) (y:=10) actual0923at260 actual0923at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0923at280 actual0923at290) (fit_append (x:=10) (y:=2) actual0923at300 actual0923at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0923
