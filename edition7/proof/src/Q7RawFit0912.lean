import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0912

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0912at0 : fitRange 9 1 2 c0912 0 10 = true := by decide +kernel
theorem actual0912at10 : fitRange 9 1 2 c0912 10 10 = true := by decide +kernel
theorem actual0912at20 : fitRange 9 1 2 c0912 20 10 = true := by decide +kernel
theorem actual0912at30 : fitRange 9 1 2 c0912 30 10 = true := by decide +kernel
theorem actual0912at40 : fitRange 9 1 2 c0912 40 10 = true := by decide +kernel
theorem actual0912at50 : fitRange 9 1 2 c0912 50 10 = true := by decide +kernel
theorem actual0912at60 : fitRange 9 1 2 c0912 60 10 = true := by decide +kernel
theorem actual0912at70 : fitRange 9 1 2 c0912 70 10 = true := by decide +kernel
theorem actual0912at80 : fitRange 9 1 2 c0912 80 10 = true := by decide +kernel
theorem actual0912at90 : fitRange 9 1 2 c0912 90 10 = true := by decide +kernel
theorem actual0912at100 : fitRange 9 1 2 c0912 100 10 = true := by decide +kernel
theorem actual0912at110 : fitRange 9 1 2 c0912 110 10 = true := by decide +kernel
theorem actual0912at120 : fitRange 9 1 2 c0912 120 10 = true := by decide +kernel
theorem actual0912at130 : fitRange 9 1 2 c0912 130 10 = true := by decide +kernel
theorem actual0912at140 : fitRange 9 1 2 c0912 140 10 = true := by decide +kernel
theorem actual0912at150 : fitRange 9 1 2 c0912 150 10 = true := by decide +kernel
theorem actual0912at160 : fitRange 9 1 2 c0912 160 10 = true := by decide +kernel
theorem actual0912at170 : fitRange 9 1 2 c0912 170 10 = true := by decide +kernel
theorem actual0912at180 : fitRange 9 1 2 c0912 180 10 = true := by decide +kernel
theorem actual0912at190 : fitRange 9 1 2 c0912 190 10 = true := by decide +kernel
theorem actual0912at200 : fitRange 9 1 2 c0912 200 10 = true := by decide +kernel
theorem actual0912at210 : fitRange 9 1 2 c0912 210 10 = true := by decide +kernel
theorem actual0912at220 : fitRange 9 1 2 c0912 220 10 = true := by decide +kernel
theorem actual0912at230 : fitRange 9 1 2 c0912 230 10 = true := by decide +kernel
theorem actual0912at240 : fitRange 9 1 2 c0912 240 10 = true := by decide +kernel
theorem actual0912at250 : fitRange 9 1 2 c0912 250 10 = true := by decide +kernel
theorem actual0912at260 : fitRange 9 1 2 c0912 260 10 = true := by decide +kernel
theorem actual0912at270 : fitRange 9 1 2 c0912 270 10 = true := by decide +kernel
theorem actual0912at280 : fitRange 9 1 2 c0912 280 10 = true := by decide +kernel
theorem actual0912at290 : fitRange 9 1 2 c0912 290 10 = true := by decide +kernel
theorem actual0912at300 : fitRange 9 1 2 c0912 300 10 = true := by decide +kernel
theorem actual0912at310 : fitRange 9 1 2 c0912 310 2 = true := by decide +kernel

theorem fitted0912 : Fitted 9 1 2 c0912 := by
  have h : central 9 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at0 actual0912at10) (fit_append (x:=10) (y:=10) actual0912at20 actual0912at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at40 actual0912at50) (fit_append (x:=10) (y:=10) actual0912at60 actual0912at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at80 actual0912at90) (fit_append (x:=10) (y:=10) actual0912at100 actual0912at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at120 actual0912at130) (fit_append (x:=10) (y:=10) actual0912at140 actual0912at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at160 actual0912at170) (fit_append (x:=10) (y:=10) actual0912at180 actual0912at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at200 actual0912at210) (fit_append (x:=10) (y:=10) actual0912at220 actual0912at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0912at240 actual0912at250) (fit_append (x:=10) (y:=10) actual0912at260 actual0912at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0912at280 actual0912at290) (fit_append (x:=10) (y:=2) actual0912at300 actual0912at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0912
