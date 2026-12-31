import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0713

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0713at0 : fitRange 7 1 3 c0713 0 10 = true := by decide +kernel
theorem actual0713at10 : fitRange 7 1 3 c0713 10 10 = true := by decide +kernel
theorem actual0713at20 : fitRange 7 1 3 c0713 20 10 = true := by decide +kernel
theorem actual0713at30 : fitRange 7 1 3 c0713 30 10 = true := by decide +kernel
theorem actual0713at40 : fitRange 7 1 3 c0713 40 10 = true := by decide +kernel
theorem actual0713at50 : fitRange 7 1 3 c0713 50 10 = true := by decide +kernel
theorem actual0713at60 : fitRange 7 1 3 c0713 60 10 = true := by decide +kernel
theorem actual0713at70 : fitRange 7 1 3 c0713 70 10 = true := by decide +kernel
theorem actual0713at80 : fitRange 7 1 3 c0713 80 10 = true := by decide +kernel
theorem actual0713at90 : fitRange 7 1 3 c0713 90 10 = true := by decide +kernel
theorem actual0713at100 : fitRange 7 1 3 c0713 100 10 = true := by decide +kernel
theorem actual0713at110 : fitRange 7 1 3 c0713 110 10 = true := by decide +kernel
theorem actual0713at120 : fitRange 7 1 3 c0713 120 10 = true := by decide +kernel
theorem actual0713at130 : fitRange 7 1 3 c0713 130 10 = true := by decide +kernel
theorem actual0713at140 : fitRange 7 1 3 c0713 140 10 = true := by decide +kernel
theorem actual0713at150 : fitRange 7 1 3 c0713 150 10 = true := by decide +kernel
theorem actual0713at160 : fitRange 7 1 3 c0713 160 10 = true := by decide +kernel
theorem actual0713at170 : fitRange 7 1 3 c0713 170 10 = true := by decide +kernel
theorem actual0713at180 : fitRange 7 1 3 c0713 180 10 = true := by decide +kernel
theorem actual0713at190 : fitRange 7 1 3 c0713 190 10 = true := by decide +kernel
theorem actual0713at200 : fitRange 7 1 3 c0713 200 10 = true := by decide +kernel
theorem actual0713at210 : fitRange 7 1 3 c0713 210 10 = true := by decide +kernel
theorem actual0713at220 : fitRange 7 1 3 c0713 220 10 = true := by decide +kernel
theorem actual0713at230 : fitRange 7 1 3 c0713 230 10 = true := by decide +kernel
theorem actual0713at240 : fitRange 7 1 3 c0713 240 10 = true := by decide +kernel
theorem actual0713at250 : fitRange 7 1 3 c0713 250 10 = true := by decide +kernel
theorem actual0713at260 : fitRange 7 1 3 c0713 260 10 = true := by decide +kernel
theorem actual0713at270 : fitRange 7 1 3 c0713 270 10 = true := by decide +kernel
theorem actual0713at280 : fitRange 7 1 3 c0713 280 10 = true := by decide +kernel
theorem actual0713at290 : fitRange 7 1 3 c0713 290 10 = true := by decide +kernel
theorem actual0713at300 : fitRange 7 1 3 c0713 300 4 = true := by decide +kernel

theorem fitted0713 : Fitted 7 1 3 c0713 := by
  have h : central 7 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0713at0 (fit_append (x:=10) (y:=10) actual0713at10 actual0713at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0713at30 actual0713at40) (fit_append (x:=10) (y:=10) actual0713at50 actual0713at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0713at70 actual0713at80) (fit_append (x:=10) (y:=10) actual0713at90 actual0713at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0713at110 actual0713at120) (fit_append (x:=10) (y:=10) actual0713at130 actual0713at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0713at150 actual0713at160) (fit_append (x:=10) (y:=10) actual0713at170 actual0713at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0713at190 actual0713at200) (fit_append (x:=10) (y:=10) actual0713at210 actual0713at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0713at230 actual0713at240) (fit_append (x:=10) (y:=10) actual0713at250 actual0713at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0713at270 actual0713at280) (fit_append (x:=10) (y:=4) actual0713at290 actual0713at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0713
