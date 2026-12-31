import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0701

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0701at0 : fitRange 7 0 1 c0701 0 10 = true := by decide +kernel
theorem actual0701at10 : fitRange 7 0 1 c0701 10 10 = true := by decide +kernel
theorem actual0701at20 : fitRange 7 0 1 c0701 20 10 = true := by decide +kernel
theorem actual0701at30 : fitRange 7 0 1 c0701 30 10 = true := by decide +kernel
theorem actual0701at40 : fitRange 7 0 1 c0701 40 10 = true := by decide +kernel
theorem actual0701at50 : fitRange 7 0 1 c0701 50 10 = true := by decide +kernel
theorem actual0701at60 : fitRange 7 0 1 c0701 60 10 = true := by decide +kernel
theorem actual0701at70 : fitRange 7 0 1 c0701 70 10 = true := by decide +kernel
theorem actual0701at80 : fitRange 7 0 1 c0701 80 10 = true := by decide +kernel
theorem actual0701at90 : fitRange 7 0 1 c0701 90 10 = true := by decide +kernel
theorem actual0701at100 : fitRange 7 0 1 c0701 100 10 = true := by decide +kernel
theorem actual0701at110 : fitRange 7 0 1 c0701 110 10 = true := by decide +kernel
theorem actual0701at120 : fitRange 7 0 1 c0701 120 10 = true := by decide +kernel
theorem actual0701at130 : fitRange 7 0 1 c0701 130 10 = true := by decide +kernel
theorem actual0701at140 : fitRange 7 0 1 c0701 140 10 = true := by decide +kernel
theorem actual0701at150 : fitRange 7 0 1 c0701 150 10 = true := by decide +kernel
theorem actual0701at160 : fitRange 7 0 1 c0701 160 10 = true := by decide +kernel
theorem actual0701at170 : fitRange 7 0 1 c0701 170 10 = true := by decide +kernel
theorem actual0701at180 : fitRange 7 0 1 c0701 180 10 = true := by decide +kernel
theorem actual0701at190 : fitRange 7 0 1 c0701 190 10 = true := by decide +kernel
theorem actual0701at200 : fitRange 7 0 1 c0701 200 10 = true := by decide +kernel
theorem actual0701at210 : fitRange 7 0 1 c0701 210 10 = true := by decide +kernel
theorem actual0701at220 : fitRange 7 0 1 c0701 220 10 = true := by decide +kernel
theorem actual0701at230 : fitRange 7 0 1 c0701 230 10 = true := by decide +kernel
theorem actual0701at240 : fitRange 7 0 1 c0701 240 10 = true := by decide +kernel
theorem actual0701at250 : fitRange 7 0 1 c0701 250 10 = true := by decide +kernel
theorem actual0701at260 : fitRange 7 0 1 c0701 260 10 = true := by decide +kernel
theorem actual0701at270 : fitRange 7 0 1 c0701 270 10 = true := by decide +kernel
theorem actual0701at280 : fitRange 7 0 1 c0701 280 10 = true := by decide +kernel
theorem actual0701at290 : fitRange 7 0 1 c0701 290 10 = true := by decide +kernel
theorem actual0701at300 : fitRange 7 0 1 c0701 300 4 = true := by decide +kernel

theorem fitted0701 : Fitted 7 0 1 c0701 := by
  have h : central 7 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0701at0 (fit_append (x:=10) (y:=10) actual0701at10 actual0701at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0701at30 actual0701at40) (fit_append (x:=10) (y:=10) actual0701at50 actual0701at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0701at70 actual0701at80) (fit_append (x:=10) (y:=10) actual0701at90 actual0701at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0701at110 actual0701at120) (fit_append (x:=10) (y:=10) actual0701at130 actual0701at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0701at150 actual0701at160) (fit_append (x:=10) (y:=10) actual0701at170 actual0701at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0701at190 actual0701at200) (fit_append (x:=10) (y:=10) actual0701at210 actual0701at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0701at230 actual0701at240) (fit_append (x:=10) (y:=10) actual0701at250 actual0701at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0701at270 actual0701at280) (fit_append (x:=10) (y:=4) actual0701at290 actual0701at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0701
