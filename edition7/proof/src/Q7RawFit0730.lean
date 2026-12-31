import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0730

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0730at0 : fitRange 7 3 0 c0730 0 10 = true := by decide +kernel
theorem actual0730at10 : fitRange 7 3 0 c0730 10 10 = true := by decide +kernel
theorem actual0730at20 : fitRange 7 3 0 c0730 20 10 = true := by decide +kernel
theorem actual0730at30 : fitRange 7 3 0 c0730 30 10 = true := by decide +kernel
theorem actual0730at40 : fitRange 7 3 0 c0730 40 10 = true := by decide +kernel
theorem actual0730at50 : fitRange 7 3 0 c0730 50 10 = true := by decide +kernel
theorem actual0730at60 : fitRange 7 3 0 c0730 60 10 = true := by decide +kernel
theorem actual0730at70 : fitRange 7 3 0 c0730 70 10 = true := by decide +kernel
theorem actual0730at80 : fitRange 7 3 0 c0730 80 10 = true := by decide +kernel
theorem actual0730at90 : fitRange 7 3 0 c0730 90 10 = true := by decide +kernel
theorem actual0730at100 : fitRange 7 3 0 c0730 100 10 = true := by decide +kernel
theorem actual0730at110 : fitRange 7 3 0 c0730 110 10 = true := by decide +kernel
theorem actual0730at120 : fitRange 7 3 0 c0730 120 10 = true := by decide +kernel
theorem actual0730at130 : fitRange 7 3 0 c0730 130 10 = true := by decide +kernel
theorem actual0730at140 : fitRange 7 3 0 c0730 140 10 = true := by decide +kernel
theorem actual0730at150 : fitRange 7 3 0 c0730 150 10 = true := by decide +kernel
theorem actual0730at160 : fitRange 7 3 0 c0730 160 10 = true := by decide +kernel
theorem actual0730at170 : fitRange 7 3 0 c0730 170 10 = true := by decide +kernel
theorem actual0730at180 : fitRange 7 3 0 c0730 180 10 = true := by decide +kernel
theorem actual0730at190 : fitRange 7 3 0 c0730 190 10 = true := by decide +kernel
theorem actual0730at200 : fitRange 7 3 0 c0730 200 10 = true := by decide +kernel
theorem actual0730at210 : fitRange 7 3 0 c0730 210 10 = true := by decide +kernel
theorem actual0730at220 : fitRange 7 3 0 c0730 220 10 = true := by decide +kernel
theorem actual0730at230 : fitRange 7 3 0 c0730 230 10 = true := by decide +kernel
theorem actual0730at240 : fitRange 7 3 0 c0730 240 10 = true := by decide +kernel
theorem actual0730at250 : fitRange 7 3 0 c0730 250 10 = true := by decide +kernel
theorem actual0730at260 : fitRange 7 3 0 c0730 260 10 = true := by decide +kernel
theorem actual0730at270 : fitRange 7 3 0 c0730 270 10 = true := by decide +kernel
theorem actual0730at280 : fitRange 7 3 0 c0730 280 10 = true := by decide +kernel
theorem actual0730at290 : fitRange 7 3 0 c0730 290 10 = true := by decide +kernel
theorem actual0730at300 : fitRange 7 3 0 c0730 300 4 = true := by decide +kernel

theorem fitted0730 : Fitted 7 3 0 c0730 := by
  have h : central 7 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0730at0 (fit_append (x:=10) (y:=10) actual0730at10 actual0730at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0730at30 actual0730at40) (fit_append (x:=10) (y:=10) actual0730at50 actual0730at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0730at70 actual0730at80) (fit_append (x:=10) (y:=10) actual0730at90 actual0730at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0730at110 actual0730at120) (fit_append (x:=10) (y:=10) actual0730at130 actual0730at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0730at150 actual0730at160) (fit_append (x:=10) (y:=10) actual0730at170 actual0730at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0730at190 actual0730at200) (fit_append (x:=10) (y:=10) actual0730at210 actual0730at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0730at230 actual0730at240) (fit_append (x:=10) (y:=10) actual0730at250 actual0730at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0730at270 actual0730at280) (fit_append (x:=10) (y:=4) actual0730at290 actual0730at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0730
