import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0813

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0813at0 : fitRange 8 1 3 c0813 0 10 = true := by decide +kernel
theorem actual0813at10 : fitRange 8 1 3 c0813 10 10 = true := by decide +kernel
theorem actual0813at20 : fitRange 8 1 3 c0813 20 10 = true := by decide +kernel
theorem actual0813at30 : fitRange 8 1 3 c0813 30 10 = true := by decide +kernel
theorem actual0813at40 : fitRange 8 1 3 c0813 40 10 = true := by decide +kernel
theorem actual0813at50 : fitRange 8 1 3 c0813 50 10 = true := by decide +kernel
theorem actual0813at60 : fitRange 8 1 3 c0813 60 10 = true := by decide +kernel
theorem actual0813at70 : fitRange 8 1 3 c0813 70 10 = true := by decide +kernel
theorem actual0813at80 : fitRange 8 1 3 c0813 80 10 = true := by decide +kernel
theorem actual0813at90 : fitRange 8 1 3 c0813 90 10 = true := by decide +kernel
theorem actual0813at100 : fitRange 8 1 3 c0813 100 10 = true := by decide +kernel
theorem actual0813at110 : fitRange 8 1 3 c0813 110 10 = true := by decide +kernel
theorem actual0813at120 : fitRange 8 1 3 c0813 120 10 = true := by decide +kernel
theorem actual0813at130 : fitRange 8 1 3 c0813 130 10 = true := by decide +kernel
theorem actual0813at140 : fitRange 8 1 3 c0813 140 10 = true := by decide +kernel
theorem actual0813at150 : fitRange 8 1 3 c0813 150 10 = true := by decide +kernel
theorem actual0813at160 : fitRange 8 1 3 c0813 160 10 = true := by decide +kernel
theorem actual0813at170 : fitRange 8 1 3 c0813 170 10 = true := by decide +kernel
theorem actual0813at180 : fitRange 8 1 3 c0813 180 10 = true := by decide +kernel
theorem actual0813at190 : fitRange 8 1 3 c0813 190 10 = true := by decide +kernel
theorem actual0813at200 : fitRange 8 1 3 c0813 200 10 = true := by decide +kernel
theorem actual0813at210 : fitRange 8 1 3 c0813 210 10 = true := by decide +kernel
theorem actual0813at220 : fitRange 8 1 3 c0813 220 10 = true := by decide +kernel
theorem actual0813at230 : fitRange 8 1 3 c0813 230 10 = true := by decide +kernel
theorem actual0813at240 : fitRange 8 1 3 c0813 240 10 = true := by decide +kernel
theorem actual0813at250 : fitRange 8 1 3 c0813 250 10 = true := by decide +kernel
theorem actual0813at260 : fitRange 8 1 3 c0813 260 10 = true := by decide +kernel
theorem actual0813at270 : fitRange 8 1 3 c0813 270 10 = true := by decide +kernel
theorem actual0813at280 : fitRange 8 1 3 c0813 280 10 = true := by decide +kernel
theorem actual0813at290 : fitRange 8 1 3 c0813 290 10 = true := by decide +kernel
theorem actual0813at300 : fitRange 8 1 3 c0813 300 8 = true := by decide +kernel

theorem fitted0813 : Fitted 8 1 3 c0813 := by
  have h : central 8 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0813at0 (fit_append (x:=10) (y:=10) actual0813at10 actual0813at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0813at30 actual0813at40) (fit_append (x:=10) (y:=10) actual0813at50 actual0813at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0813at70 actual0813at80) (fit_append (x:=10) (y:=10) actual0813at90 actual0813at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0813at110 actual0813at120) (fit_append (x:=10) (y:=10) actual0813at130 actual0813at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0813at150 actual0813at160) (fit_append (x:=10) (y:=10) actual0813at170 actual0813at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0813at190 actual0813at200) (fit_append (x:=10) (y:=10) actual0813at210 actual0813at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0813at230 actual0813at240) (fit_append (x:=10) (y:=10) actual0813at250 actual0813at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0813at270 actual0813at280) (fit_append (x:=10) (y:=8) actual0813at290 actual0813at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0813
