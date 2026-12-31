import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0910

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0910at0 : fitRange 9 1 0 c0910 0 10 = true := by decide +kernel
theorem actual0910at10 : fitRange 9 1 0 c0910 10 10 = true := by decide +kernel
theorem actual0910at20 : fitRange 9 1 0 c0910 20 10 = true := by decide +kernel
theorem actual0910at30 : fitRange 9 1 0 c0910 30 10 = true := by decide +kernel
theorem actual0910at40 : fitRange 9 1 0 c0910 40 10 = true := by decide +kernel
theorem actual0910at50 : fitRange 9 1 0 c0910 50 10 = true := by decide +kernel
theorem actual0910at60 : fitRange 9 1 0 c0910 60 10 = true := by decide +kernel
theorem actual0910at70 : fitRange 9 1 0 c0910 70 10 = true := by decide +kernel
theorem actual0910at80 : fitRange 9 1 0 c0910 80 10 = true := by decide +kernel
theorem actual0910at90 : fitRange 9 1 0 c0910 90 10 = true := by decide +kernel
theorem actual0910at100 : fitRange 9 1 0 c0910 100 10 = true := by decide +kernel
theorem actual0910at110 : fitRange 9 1 0 c0910 110 10 = true := by decide +kernel
theorem actual0910at120 : fitRange 9 1 0 c0910 120 10 = true := by decide +kernel
theorem actual0910at130 : fitRange 9 1 0 c0910 130 10 = true := by decide +kernel
theorem actual0910at140 : fitRange 9 1 0 c0910 140 10 = true := by decide +kernel
theorem actual0910at150 : fitRange 9 1 0 c0910 150 10 = true := by decide +kernel
theorem actual0910at160 : fitRange 9 1 0 c0910 160 10 = true := by decide +kernel
theorem actual0910at170 : fitRange 9 1 0 c0910 170 10 = true := by decide +kernel
theorem actual0910at180 : fitRange 9 1 0 c0910 180 10 = true := by decide +kernel
theorem actual0910at190 : fitRange 9 1 0 c0910 190 10 = true := by decide +kernel
theorem actual0910at200 : fitRange 9 1 0 c0910 200 10 = true := by decide +kernel
theorem actual0910at210 : fitRange 9 1 0 c0910 210 10 = true := by decide +kernel
theorem actual0910at220 : fitRange 9 1 0 c0910 220 10 = true := by decide +kernel
theorem actual0910at230 : fitRange 9 1 0 c0910 230 10 = true := by decide +kernel
theorem actual0910at240 : fitRange 9 1 0 c0910 240 10 = true := by decide +kernel
theorem actual0910at250 : fitRange 9 1 0 c0910 250 10 = true := by decide +kernel
theorem actual0910at260 : fitRange 9 1 0 c0910 260 10 = true := by decide +kernel
theorem actual0910at270 : fitRange 9 1 0 c0910 270 10 = true := by decide +kernel
theorem actual0910at280 : fitRange 9 1 0 c0910 280 10 = true := by decide +kernel
theorem actual0910at290 : fitRange 9 1 0 c0910 290 10 = true := by decide +kernel
theorem actual0910at300 : fitRange 9 1 0 c0910 300 10 = true := by decide +kernel
theorem actual0910at310 : fitRange 9 1 0 c0910 310 2 = true := by decide +kernel

theorem fitted0910 : Fitted 9 1 0 c0910 := by
  have h : central 9 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at0 actual0910at10) (fit_append (x:=10) (y:=10) actual0910at20 actual0910at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at40 actual0910at50) (fit_append (x:=10) (y:=10) actual0910at60 actual0910at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at80 actual0910at90) (fit_append (x:=10) (y:=10) actual0910at100 actual0910at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at120 actual0910at130) (fit_append (x:=10) (y:=10) actual0910at140 actual0910at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at160 actual0910at170) (fit_append (x:=10) (y:=10) actual0910at180 actual0910at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at200 actual0910at210) (fit_append (x:=10) (y:=10) actual0910at220 actual0910at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0910at240 actual0910at250) (fit_append (x:=10) (y:=10) actual0910at260 actual0910at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0910at280 actual0910at290) (fit_append (x:=10) (y:=2) actual0910at300 actual0910at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0910
