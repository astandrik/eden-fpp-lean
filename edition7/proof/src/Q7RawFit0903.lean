import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0903

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0903at0 : fitRange 9 0 3 c0903 0 10 = true := by decide +kernel
theorem actual0903at10 : fitRange 9 0 3 c0903 10 10 = true := by decide +kernel
theorem actual0903at20 : fitRange 9 0 3 c0903 20 10 = true := by decide +kernel
theorem actual0903at30 : fitRange 9 0 3 c0903 30 10 = true := by decide +kernel
theorem actual0903at40 : fitRange 9 0 3 c0903 40 10 = true := by decide +kernel
theorem actual0903at50 : fitRange 9 0 3 c0903 50 10 = true := by decide +kernel
theorem actual0903at60 : fitRange 9 0 3 c0903 60 10 = true := by decide +kernel
theorem actual0903at70 : fitRange 9 0 3 c0903 70 10 = true := by decide +kernel
theorem actual0903at80 : fitRange 9 0 3 c0903 80 10 = true := by decide +kernel
theorem actual0903at90 : fitRange 9 0 3 c0903 90 10 = true := by decide +kernel
theorem actual0903at100 : fitRange 9 0 3 c0903 100 10 = true := by decide +kernel
theorem actual0903at110 : fitRange 9 0 3 c0903 110 10 = true := by decide +kernel
theorem actual0903at120 : fitRange 9 0 3 c0903 120 10 = true := by decide +kernel
theorem actual0903at130 : fitRange 9 0 3 c0903 130 10 = true := by decide +kernel
theorem actual0903at140 : fitRange 9 0 3 c0903 140 10 = true := by decide +kernel
theorem actual0903at150 : fitRange 9 0 3 c0903 150 10 = true := by decide +kernel
theorem actual0903at160 : fitRange 9 0 3 c0903 160 10 = true := by decide +kernel
theorem actual0903at170 : fitRange 9 0 3 c0903 170 10 = true := by decide +kernel
theorem actual0903at180 : fitRange 9 0 3 c0903 180 10 = true := by decide +kernel
theorem actual0903at190 : fitRange 9 0 3 c0903 190 10 = true := by decide +kernel
theorem actual0903at200 : fitRange 9 0 3 c0903 200 10 = true := by decide +kernel
theorem actual0903at210 : fitRange 9 0 3 c0903 210 10 = true := by decide +kernel
theorem actual0903at220 : fitRange 9 0 3 c0903 220 10 = true := by decide +kernel
theorem actual0903at230 : fitRange 9 0 3 c0903 230 10 = true := by decide +kernel
theorem actual0903at240 : fitRange 9 0 3 c0903 240 10 = true := by decide +kernel
theorem actual0903at250 : fitRange 9 0 3 c0903 250 10 = true := by decide +kernel
theorem actual0903at260 : fitRange 9 0 3 c0903 260 10 = true := by decide +kernel
theorem actual0903at270 : fitRange 9 0 3 c0903 270 10 = true := by decide +kernel
theorem actual0903at280 : fitRange 9 0 3 c0903 280 10 = true := by decide +kernel
theorem actual0903at290 : fitRange 9 0 3 c0903 290 10 = true := by decide +kernel
theorem actual0903at300 : fitRange 9 0 3 c0903 300 10 = true := by decide +kernel
theorem actual0903at310 : fitRange 9 0 3 c0903 310 2 = true := by decide +kernel

theorem fitted0903 : Fitted 9 0 3 c0903 := by
  have h : central 9 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at0 actual0903at10) (fit_append (x:=10) (y:=10) actual0903at20 actual0903at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at40 actual0903at50) (fit_append (x:=10) (y:=10) actual0903at60 actual0903at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at80 actual0903at90) (fit_append (x:=10) (y:=10) actual0903at100 actual0903at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at120 actual0903at130) (fit_append (x:=10) (y:=10) actual0903at140 actual0903at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at160 actual0903at170) (fit_append (x:=10) (y:=10) actual0903at180 actual0903at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at200 actual0903at210) (fit_append (x:=10) (y:=10) actual0903at220 actual0903at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0903at240 actual0903at250) (fit_append (x:=10) (y:=10) actual0903at260 actual0903at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0903at280 actual0903at290) (fit_append (x:=10) (y:=2) actual0903at300 actual0903at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0903
