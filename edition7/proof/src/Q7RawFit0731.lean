import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0731

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0731at0 : fitRange 7 3 1 c0731 0 10 = true := by decide +kernel
theorem actual0731at10 : fitRange 7 3 1 c0731 10 10 = true := by decide +kernel
theorem actual0731at20 : fitRange 7 3 1 c0731 20 10 = true := by decide +kernel
theorem actual0731at30 : fitRange 7 3 1 c0731 30 10 = true := by decide +kernel
theorem actual0731at40 : fitRange 7 3 1 c0731 40 10 = true := by decide +kernel
theorem actual0731at50 : fitRange 7 3 1 c0731 50 10 = true := by decide +kernel
theorem actual0731at60 : fitRange 7 3 1 c0731 60 10 = true := by decide +kernel
theorem actual0731at70 : fitRange 7 3 1 c0731 70 10 = true := by decide +kernel
theorem actual0731at80 : fitRange 7 3 1 c0731 80 10 = true := by decide +kernel
theorem actual0731at90 : fitRange 7 3 1 c0731 90 10 = true := by decide +kernel
theorem actual0731at100 : fitRange 7 3 1 c0731 100 10 = true := by decide +kernel
theorem actual0731at110 : fitRange 7 3 1 c0731 110 10 = true := by decide +kernel
theorem actual0731at120 : fitRange 7 3 1 c0731 120 10 = true := by decide +kernel
theorem actual0731at130 : fitRange 7 3 1 c0731 130 10 = true := by decide +kernel
theorem actual0731at140 : fitRange 7 3 1 c0731 140 10 = true := by decide +kernel
theorem actual0731at150 : fitRange 7 3 1 c0731 150 10 = true := by decide +kernel
theorem actual0731at160 : fitRange 7 3 1 c0731 160 10 = true := by decide +kernel
theorem actual0731at170 : fitRange 7 3 1 c0731 170 10 = true := by decide +kernel
theorem actual0731at180 : fitRange 7 3 1 c0731 180 10 = true := by decide +kernel
theorem actual0731at190 : fitRange 7 3 1 c0731 190 10 = true := by decide +kernel
theorem actual0731at200 : fitRange 7 3 1 c0731 200 10 = true := by decide +kernel
theorem actual0731at210 : fitRange 7 3 1 c0731 210 10 = true := by decide +kernel
theorem actual0731at220 : fitRange 7 3 1 c0731 220 10 = true := by decide +kernel
theorem actual0731at230 : fitRange 7 3 1 c0731 230 10 = true := by decide +kernel
theorem actual0731at240 : fitRange 7 3 1 c0731 240 10 = true := by decide +kernel
theorem actual0731at250 : fitRange 7 3 1 c0731 250 10 = true := by decide +kernel
theorem actual0731at260 : fitRange 7 3 1 c0731 260 10 = true := by decide +kernel
theorem actual0731at270 : fitRange 7 3 1 c0731 270 10 = true := by decide +kernel
theorem actual0731at280 : fitRange 7 3 1 c0731 280 10 = true := by decide +kernel
theorem actual0731at290 : fitRange 7 3 1 c0731 290 10 = true := by decide +kernel
theorem actual0731at300 : fitRange 7 3 1 c0731 300 4 = true := by decide +kernel

theorem fitted0731 : Fitted 7 3 1 c0731 := by
  have h : central 7 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0731at0 (fit_append (x:=10) (y:=10) actual0731at10 actual0731at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0731at30 actual0731at40) (fit_append (x:=10) (y:=10) actual0731at50 actual0731at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0731at70 actual0731at80) (fit_append (x:=10) (y:=10) actual0731at90 actual0731at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0731at110 actual0731at120) (fit_append (x:=10) (y:=10) actual0731at130 actual0731at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0731at150 actual0731at160) (fit_append (x:=10) (y:=10) actual0731at170 actual0731at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0731at190 actual0731at200) (fit_append (x:=10) (y:=10) actual0731at210 actual0731at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0731at230 actual0731at240) (fit_append (x:=10) (y:=10) actual0731at250 actual0731at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0731at270 actual0731at280) (fit_append (x:=10) (y:=4) actual0731at290 actual0731at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0731
